module Year2019
  module Day3
    class Problem2 < Problem
      Coord = Data.define(:x, :y, :steps) do
        def distance =  x.abs + y.abs

        def r = Coord.new(x + 1, y, steps + 1)
        def d = Coord.new(x, y - 1, steps + 1)
        def u = Coord.new(x, y + 1, steps + 1)
        def l = Coord.new(x - 1, y, steps + 1)
      end

      def self.test_input
        "R75,D30,R83,U83,L12,D49,R71,U7,L72
        U62,R66,U55,R34,D71,R55,D58,R83
"
      end

      def self.test_result
        610
      end

      def result
        coords1 = coordinates(lines[0])
        coords2 = coordinates(lines[1])

        intersection = coords1.keys & coords2.keys
        intersection.map do |key|
          coords1[key] + coords2[key]
        end.min
      end

      def coordinates(line)
        line = line.strip
        current = Coord.new(0, 0, 0)
        result = []
        line.split(",").each do |move|
          distance = move[1..].to_i
          distance.times do
            diff = move[0].downcase
            current = current.send(diff)
            result << current
          end
        end

        result
          .group_by { |coord| [coord.x, coord.y] }
          .transform_values { |coords| coords.min_by(&:steps).steps }
      end
    end
  end
end
