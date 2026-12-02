module Year2019
  module Day3
    class Problem1 < Problem
      def self.test_input
        "R75,D30,R83,U83,L12,D49,R71,U7,L72
        U62,R66,U55,R34,D71,R55,D58,R83
"
      end

      def self.test_result
        159
      end

      def result
        coords1 = coordinates(lines[0])
        coords2 = coordinates(lines[1])

        intersection = coords1 & coords2
        result = intersection.min_by { |x, y| x.abs + y.abs }
        result.map(&:abs).sum
      end

      def coordinates(line)
        line = line.strip
        current = [0, 0]
        result = []
        line.split(",").each do |move|
          distance = move[1..].to_i
          diff =
            case move[0]
            when "R" then [1, 0]
            when "D" then [0, -1]
            when "U" then [0, 1]
            when "L" then [-1, 0]
            else raise "Unexpected movement type: #{move}"
            end

          distance.times do
            current = sum(current, diff)
            result << current
          end
        end
        result
      end

      def sum(a1, a2)
        a1.zip(a2).map(&:sum)
      end
    end
  end
end
