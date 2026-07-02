<h1 align="center">docker-redis-bullstudio</h1>

<p align="center">
Modern, sleek queue dashboard for <a href="https://docs.bullmq.io/">BullMQ</a> and <a href="https://github.com/OptimalBits/bull">Bull</a> (with an embedded Redis instance).
</p>

<p align="center">View official <a href="https://bullstudio.dev/docs">docs &#8594;</a></p>

## Docker Variables
Available arguments for this docker image:

| Variable               | Description                                                 | Recommendation |
|------------------------|-------------------------------------------------------------|----------------|
| -p 4000:4000           | Expose Bullstudio Frontend (Default: 4000)                  | Required       | 
| -v redis_data:/data    | Bind external redis volume (Default: /data)                 | Recommended    |
| -p 6379:6379           | Expose Redis externally (Default: 6379)                     | Optional       |
| -e REDIS_SECRET        | Redis Password (Default: "secret")                          | Optional       |
| -e BULLSTUDIO_USERNAME | Bullstudio Frontend Credentials (Default: "bullstudio")     | Optional       |
| -e BULLSTUDIO_PASSWORD | Bullstudio Frontend Credentials (Default: "change-me")      | Optional       |

## License
MIT
