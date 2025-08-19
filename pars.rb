require 'csv'

def run
  pars("/test")
end

private

def pars(some_file)
  hash_array = []
  CSV.foreach(some_file) do |row|
    hash_array << { timestamp: row[0], transaction_id: row[1], user_id: row[2], amount: row[3] }
  end

  result = quick_sort(hash_array)
  recording(result)
end

def quick_sort(arr)
  return arr if arr.length <= 1

  pivot = arr.first[:amount].to_f

  left, right = arr.partition {|x| x[:amount].to_f >= pivot}
  middle, left = left.partition {|x| x[:amount].to_f == pivot}

  quick_sort(left) + middle + quick_sort(right)
end

def recording(result)
  record_file = "test_1"
  CSV.open(record_file, 'a') do |csv|
    result.each do |row|
      csv << row.values
    end
  end
end

run
