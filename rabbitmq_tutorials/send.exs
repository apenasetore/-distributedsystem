{:ok, connection} = AMQP.Connection.open
{:ok, channel} = AMQP.Channel.open(connection)


AMQP.Queue.declare(channel, "hello", durable: true, arguments: [{"x-queue-type", :longstr, "quorum"}])

def recursive_publish(channel, count) when count > 0 do
  AMQP.Basic.publish(channel, "", "hello", "Hello World! I am a message from Elixir! Most of my code is in the RabbitmqTutorials module, but I am just a simple script to send a message to the queue.")
  IO.puts " [x] Sent 'Hello World!'"
  recursive_publish(channel, count - 1)
end

for _ <- 1..10 do
  AMQP.Basic.publish(channel, "", "hello", "Hello World! I am a message from Elixir! Most of my code is in the RabbitmqTutorials module, but I am just a simple script to send a message to the queue.")
  IO.puts " [x] Sent 'Hello World!'"
end

AMQP.Connection.close(connection)
