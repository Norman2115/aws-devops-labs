const { S3Client, GetObjectCommand, PutObjectCommand } = require('@aws-sdk/client-s3');
const sharp = require('sharp');

const s3 = new S3Client();

exports.handler = async (event) => {
  try {
    const srcBucket = event.Records[0].s3.bucket.name;
    const srcKey = decodeURIComponent(event.Records[0].s3.object.key.replace(/\+/g, ' '));
    
    const dstBucket = process.env.DEST_BUCKET;

    if (!dstBucket) {
      throw new Error("DEST_BUCKET environment variable is missing.");
    }

    if (srcBucket === dstBucket && srcKey.startsWith('thumb-')) {
      console.log(`Skipping: Object ${srcKey} is already a thumbnail.`);
      return { statusCode: 200, body: 'Skipped thumbnail' };
    }

    const dstKey = 'thumb-' + srcKey;

    // 1. Get the image from S3
    console.log(`Fetching s3://${srcBucket}/${srcKey}`);
    const origImage = await s3.send(new GetObjectCommand({ 
      Bucket: srcBucket, 
      Key: srcKey 
    }));

    // 2. Convert the SDK v3 Stream to a Buffer
    const byteArray = await origImage.Body.transformToByteArray();
    const imageBuffer = Buffer.from(byteArray);

    // 3. Resize the image
    console.log(`Resizing image...`);
    const resizedBuffer = await sharp(imageBuffer)
      .resize(200, 200)
      .jpeg() // Force format to JPEG so it matches the ContentType below
      .toBuffer();

    // 4. Put the thumbnail into the destination bucket
    console.log(`Uploading to s3://${dstBucket}/${dstKey}`);
    await s3.send(new PutObjectCommand({
      Bucket: dstBucket,
      Key: dstKey,
      Body: resizedBuffer,
      ContentType: 'image/jpeg'
    }));

    console.log(`Successfully resized and uploaded to ${dstBucket}/${dstKey}`);
    
    return {
      statusCode: 200,
      body: `Thumbnail created at s3://${dstBucket}/${dstKey}`
    };

  } catch (error) {
    console.error('Error processing image:', error);
    throw error; 
  }
};