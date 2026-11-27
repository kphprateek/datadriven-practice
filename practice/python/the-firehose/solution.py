def aggregate_events(events: list[dict], bucket_width: int) -> list[dict]:
  
  # Dictionary to hold bucket data keyed by bucket_start
  buckets = {}

  for event in events:
    # Calculate the starting boundary of the bucket for this event
    bucket_start = (event["timestamp"] // bucket_width) * bucket_width
    
    # Initialize the bucket if it doesn't exist yet
    if bucket_start not in buckets:
      buckets[bucket_start] = {"count": 0, "total": 0, "bucket_start": bucket_start}
    
    # Aggregate values
    buckets[bucket_start]["count"] += 1
    buckets[bucket_start]["total"] += event["value"]

  # Convert the dictionary values into a sorted list by bucket_start
  event2 = [buckets[k] for k in sorted(buckets.keys())]

  return event2
    
