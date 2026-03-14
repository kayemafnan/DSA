//--------------Stack and queue----------
//Stack
// void main() {
//   Stack<int> stack = Stack();
//   stack.push(23);
//   stack.push(34);
//   stack.push(46);
//   stack.push(56);
//   print(stack);
//   stack.pop();
//   stack.pop();
//   stack.pop();
//   stack.pop();
//   print("The top item is: ${stack.peek()}");

// }

// //class Stack <T>{} এখানে <T> দেওয়া হয় Generic ব্যবহার করার জন্য।
// //অর্থাৎ এই Stack class টি যে কোনো টাইপের ডাটা নিয়ে কাজ করতে পারবে।
// class Stack<T> {
//   List<T> _item = [];

//   void push(T value) {
//     _item.add(value);
//   }

//   T pop() {
//     if (isEmpty) {
//       throw Exception("Stack is empty");
//     }
//     //void hoy nai karn void er keno return type nai,"T" generic howai je keno type hoite pare like String,int
//     return _item.removeLast();
//   }

//   T? peek() {
//     if (isEmpty) {
//       return null;
//     }
//     return _item.last;
//   }

//   bool get isEmpty => _item
//       .isEmpty; // get ব্যবহার করা হয় method কে property এর মতো ব্যবহার করার জন্য।
//   bool get isNotEmpty => _item.isNotEmpty;
//   void clear() {
//     _item.clear();
//   }

//   @override
//   String toString() {
//     return '------------Top----------\n'
//         '${_item.reversed.join('\n')} \n'
//         '\n---------------------------';
//   }
// }

//-------------Queue---------------------

void main() {
  Queue<int> queue = Queue();
  queue.Enqueue(3);
  queue.Enqueue(4);
  queue.Enqueue(5);
  print(queue);
  queue.Dequeue();
  queue.Dequeue();
  queue.Dequeue();
  print("The first Item is: ${queue.peek()}");
}

class Queue<T> {
  final List<T> _items = [];

  void Enqueue(T value) {
    _items.add(value);
  }

  T Dequeue() {
    if (isEmpty) {
      throw Exception("Item list is Empty");
    }
    return _items.removeAt(0);
  }

  T? peek() {
    if (isEmpty) {
      return null;
    }
    return _items.first;
  }

  void Clear() {
    _items.clear();
  }

  bool get isEmpty => _items.isEmpty;
  bool get isNotEmpty => _items.isNotEmpty;
  @override
  String toString() {
    return _items.toString();
  }
}
