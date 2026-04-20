WORKSPACE_LOCATION=$(pwd)
SCRIPT_FILE_NAME=glue-pyspark.py

docker run -it -v ~/.aws:/home/glue_user/.aws -v ${WORKSPACE_LOCATION}:/home/glue_user/workspace/ \
-e AWS_PROFILE=default -e DISABLE_SSL=true --rm -p 4040:4040 -p 18080:18080 \
--name glue_spark_submit amazon/aws-glue-libs:glue_libs_4.0.0_image_01 spark-submit /home/glue_user/workspace/${SCRIPT_FILE_NAME}

# for Windows
docker run -it \
-v ~/.aws:/home/glue_user/.aws \
-v "/c/Users/Fred/OneDrive/Desktop/L2-Music-DynamoDB-GlueSparkPython-S3":/home/glue_user/workspace \
-e AWS_PROFILE=default \
-e DISABLE_SSL=true \
--rm -p 4040:4040 -p 18080:18080 \
--name glue_spark_submit \
amazon/aws-glue-libs:glue_libs_4.0.0_image_01 \
spark-submit /home/glue_user/workspace/glue-pyspark.py

###################################
# For windows poewerShell
docker run -it `
-v "$HOME\.aws:/home/glue_user/.aws" `
-v "C:\Users\Fred\OneDrive\Desktop\L2-Music-DynamoDB-GlueSparkPython-S3:/home/glue_user/workspace" `
-e AWS_PROFILE=default `
-e DISABLE_SSL=true `
--rm -p 4040:4040 -p 18080:18080 `
--name glue_spark_submit `
amazon/aws-glue-libs:glue_libs_4.0.0_image_01 `
spark-submit /home/glue_user/workspace/glue-pyspark.py