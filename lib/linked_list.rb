class LinkedList 
  
  def initialize
    @list = []
  end

  def append(value)
    node = create_node(value)
    unless @list.empty?
      @list.last.next_node = node 
    end
    @list.push(node)
  end

  def prepend(value)
    node = create_node(value, @list.first)
    @list.unshift(node)
  end

  def size
    @list.size 
  end

  def head
    return nil if @list.empty? 
    @list.first.value
  end

  def tail
    return nil if @list.empty? 
    @list.last.value
  end

  def at(index)
    return nil if @list[index].nil?
    @list[index].value
  end

  def pop
    return nil if @list.empty?
    @list.shift.value
  end

  def contains?(value)
    @list.any? { |node| node.value == value}
  end

  def index(value)
    @list.each_with_index do |node, index|
      return index if node.value == value
    end

    nil 
  end

  def to_s
    string = ''
    @list.each do |node|
      string += "( #{node.value} ) --> "
    end
    string += ' nil '
    string
  end

  def insert_at(index, *values)
    values.reverse_each do |value|
      # insert node 
      node = create_node(value)
      # update previous node next_node
      @list[index].next_node = node 
      @list.insert(index, node)
    end
    @list[index].next_node = @list[index + 1]
  end

  def remove_at(index)
    node = @list.delete_at(index)
    @list[index - 1].next_node = node.next_node
  end

  private 
  def create_node(value, next_node = nil)
     Node.new(value, next_node)
  end


end

class Node 
  attr_accessor :next_node
  attr_reader :value
  def initialize(value = nil, next_node = nil)
    @value = value
    @next_node = nil
  end

end

list = LinkedList.new

list.append('dog')
list.append('cat')
list.append('parrot')
list.append('hamster')
list.append('snake')
list.append('turtle')

list.insert_at(1, 2,3,4,5)

puts list 