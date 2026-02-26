# Lista doble enlazada
# Nodos cada uno contiene un dato -> valor
# referencias al anterior y siguiente nodo


class Node
  attr_accessor :next, :prev, :val
  def initialize(val)
    @val = val
    @next = nil
    @prev = nil
  end
end

class DoubleLinkedList
  def initialize
    @head = nil
    @tail = nil
    @size = 0
  end

  def insert_head(data)
    new_node = Node.new(data)
    if @head.nil?
      @head = new_node
      @tail = new_node
    else
      new_node.next = @head
      @head.prev = new_node
      @head = new_node
    end
    @size += 1
  end

  def insert_tail(data)
    # @tail = 15
    # new_node = 20
    # new_node.prev = 15
    # @tail.next = new_node = 20
    # @tail = new_node = 20
    new_node = Node.new(data)
    if @tail.nil?
      @tail = new_node
    else
      new_node.prev = @tail
      @tail.next = new_node
      @tail = new_node
    end
    @size += 1
  end

  def remove_node_by_value(data)
    current = @head
    while current
      if current.val == data
        remove_node(current)
        @size -= 1
      else
        current = current.next
      end
    end
  end

  def remove_duplicated
    seen = []
    current = @head

    while current
      if seen.key?(current)
        next_node = current.next
        remove_node(current)
        @size -= 1
        current = next_node
      else
        seen[current.val] = true
        current = current.next
      end
    end
  end

  def remove_node(data)
    data.prev ? data.prev.next = data.next : @head = data.next
    data.next ? data.next.prev = data.prev : @tail = data.prev
  end

  def search_by_element(data)
    current = @head
    index = 0
    while current
      return index if current == data
      index +=1
    end
    -1
  end

  def size
    list = []
    current = @head
    while current
      list << current
      current = current.next
    end
    p "Size of the Doubly Linked List #{list.length}"
  end
end

list = DoubleLinkedList.new

list.insert_head(10)   # [10]
list.insert_head(5)    # [5] ⇄ [10]
list.insert_tail(20)   # [5] ⇄ [10] ⇄ [20]
list.insert_tail(10)   # [5] ⇄ [10] ⇄ [20] ⇄ [10]

list.size              # "Size of the Doubly Linked List 4"
list.search_by_element(5)

# list.remove_node_by_value(10) 

# list.size
