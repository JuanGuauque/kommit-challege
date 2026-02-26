# Documentación: Doubly Linked List en Ruby

## ¿Qué es una Lista Doblemente Enlazada?

Una **lista doblemente enlazada** es una estructura de datos donde cada elemento (nodo) almacena un valor y dos referencias: una al nodo siguiente y otra al nodo anterior. Esto permite recorrer la lista en ambas direcciones.

```
nil ← [nodo1] ⇄ [nodo2] ⇄ [nodo3] → nil
       (head)                (tail)
```

---

## Clases

### `Node`

Representa cada elemento de la lista.

| Atributo | Descripción |
|----------|-------------|
| `@val`   | El valor almacenado en el nodo |
| `@next`  | Referencia al siguiente nodo |
| `@prev`  | Referencia al nodo anterior |

**Ejemplo de uso:**
```ruby
node = Node.new(10)
node.val  # => 10
node.next # => nil
node.prev # => nil
```

---

### `DoubleLinkedList`

Gestiona la lista completa. Internamente mantiene:

- `@head` → primer nodo de la lista
- `@tail` → último nodo de la lista
- `@size` → contador de nodos

---

## Métodos

### `insert_head(data)`

Inserta un nuevo nodo **al inicio** de la lista.

- Si la lista está vacía, el nuevo nodo se convierte en `head` y `tail`.
- Si ya tiene elementos, el nuevo nodo apunta al `head` actual y pasa a ser el nuevo `head`.

```ruby
list = DoubleLinkedList.new
list.insert_head(10)  # Lista: [10]
list.insert_head(20)  # Lista: [20] ⇄ [10]
list.insert_head(30)  # Lista: [30] ⇄ [20] ⇄ [10]
```

---

### `insert_tail(data)`

Inserta un nuevo nodo **al final** de la lista.

- Si la lista está vacía, el nuevo nodo se convierte en `tail`.
- Si ya tiene elementos, el nuevo nodo queda después del `tail` actual y pasa a ser el nuevo `tail`.

```ruby
list = DoubleLinkedList.new
list.insert_tail(10)  # Lista: [10]
list.insert_tail(20)  # Lista: [10] ⇄ [20]
list.insert_tail(30)  # Lista: [10] ⇄ [20] ⇄ [30]
```

> ⚠️ **Bug conocido:** Cuando la lista está vacía, el código asigna `@tail = new_node.val` (un valor entero) en lugar de `@tail = new_node` (el nodo). Esto causará errores al intentar usar `@tail` como objeto.

---

### `remove_node_by_value(data)`

Recorre la lista y elimina todos los nodos cuyo valor sea igual a `data`.

```ruby
# Lista: [10] ⇄ [20] ⇄ [10] ⇄ [30]
list.remove_node_by_value(10)
# Lista: [20] ⇄ [30]
```

> ⚠️ **Bug conocido:** Llama a `remove_node(data)` pero `remove_node` no recibe parámetros y usa la variable `current` que no está en su scope. El método `remove_node` debería recibir el nodo actual como argumento.

---

### `remove_duplicated`

Recorre la lista y elimina los nodos con valores **duplicados**, conservando la primera aparición de cada valor.

> ⚠️ **Bug conocido:** Usa `seen.key?(current)` pero `seen` es un `Array` (`[]`), no un `Hash` (`{}`). Debería ser `seen = {}`. Además, llama a `remove_node(data)` en lugar de `remove_node(current)`.

---

### `remove_node(data)`

Método auxiliar que desconecta un nodo de la lista ajustando los punteros de sus vecinos.

- Si el nodo tiene anterior: conecta el anterior con el siguiente.
- Si no tiene anterior (es el `head`): actualiza `@head`.
- Si el nodo tiene siguiente: conecta el siguiente con el anterior.
- Si no tiene siguiente (es el `tail`): actualiza `@tail`.

> ⚠️ **Bug conocido:** Usa la variable `current` directamente pero esta no es un parámetro del método. Debería definirse como `def remove_node(current)`.

---

### `search_by_element(data)`

Busca un elemento en la lista y retorna su **índice** (posición desde 0). Si no lo encuentra, retorna `-1`.

```ruby
# Lista: [10] ⇄ [20] ⇄ [30]
list.search_by_element(20)  # => 1
list.search_by_element(99)  # => -1
```

### `size`

Recorre la lista, cuenta los nodos e imprime el tamaño en consola.

```ruby
list.size
# => "Size of the Doubly Linked List 3"
```

> ℹ️ **Nota:** Este método ya cuenta el tamaño recorriendo la lista en lugar de usar el atributo `@size`.

## Flujo de ejecución básico

```ruby
list = DoubleLinkedList.new

list.insert_head(10)   # [10]
list.insert_head(5)    # [5] ⇄ [10]
list.insert_tail(20)   # [5] ⇄ [10] ⇄ [20]
list.insert_tail(10)   # [5] ⇄ [10] ⇄ [20] ⇄ [10]

list.size              # "Size of the Doubly Linked List 4"

list.remove_node_by_value(10)  # Elimina los nodos con valor 10
# Resultado esperado: [5] ⇄ [20]
```