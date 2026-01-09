# 50 JavaScript Questions with Answers and Examples

## Beginner Level (Questions 1-20)

### 1. What are the different data types in JavaScript?

**Answer:** JavaScript has 7 primitive data types and 1 reference type:

- Primitives: `string`, `number`, `boolean`, `undefined`, `null`, `symbol`, `bigint`
- Reference: `object` (includes arrays, functions, dates, etc.)

**Example:**

```javascript
let str = "Hello"; // string
let num = 42; // number
let bool = true; // boolean
let undef; // undefined
let empty = null; // null
let sym = Symbol("id"); // symbol
let bigNum = 123n; // bigint
let obj = { name: "John" }; // object
```

### 2. What is the difference between `var`, `let`, and `const`?

**Answer:**

- `var`: Function-scoped, can be redeclared, hoisted with undefined value
- `let`: Block-scoped, cannot be redeclared, hoisted without initialization
- `const`: Block-scoped, cannot be redeclared or reassigned, must be initialized

**Example:**

```javascript
var x = 1;
var x = 2; // OK

let y = 1;
// let y = 2; // Error: Cannot redeclare

const z = 1;
// z = 2; // Error: Cannot reassign

if (true) {
  var a = 1;
  let b = 2;
  const c = 3;
}
console.log(a); // 1
// console.log(b); // Error: b is not defined
```

### 3. What is hoisting in JavaScript?

**Answer:** Hoisting is JavaScript's behavior of moving declarations to the top of their scope before code execution. Variables declared with `var` and function declarations are hoisted.

**Example:**

```javascript
console.log(x); // undefined (not an error)
var x = 5;

// Function hoisting
greet(); // "Hello!" - works before declaration
function greet() {
  console.log("Hello!");
}

// let/const are hoisted but not initialized
// console.log(y); // ReferenceError
let y = 10;
```

### 4. What is the difference between `==` and `===`?

**Answer:**

- `==` (loose equality): Compares values after type coercion
- `===` (strict equality): Compares both value and type without coercion

**Example:**

```javascript
console.log(5 == "5"); // true (string coerced to number)
console.log(5 === "5"); // false (different types)

console.log(null == undefined); // true
console.log(null === undefined); // false

console.log(0 == false); // true
console.log(0 === false); // false
```

### 5. What are truthy and falsy values?

**Answer:** Falsy values: `false`, `0`, `""`, `null`, `undefined`, `NaN`. Everything else is truthy.

**Example:**

```javascript
// Falsy values
if (!false) console.log("false is falsy");
if (!0) console.log("0 is falsy");
if (!"") console.log("empty string is falsy");
if (!null) console.log("null is falsy");
if (!undefined) console.log("undefined is falsy");
if (!NaN) console.log("NaN is falsy");

// Truthy values
if ("0") console.log("'0' is truthy");
if ([]) console.log("empty array is truthy");
if ({}) console.log("empty object is truthy");
```

### 6. What are template literals?

**Answer:** Template literals are string literals allowing embedded expressions, multi-line strings, and string interpolation using backticks.

**Example:**

```javascript
const name = "Alice";
const age = 25;

// String interpolation
const message = `Hello, my name is ${name} and I'm ${age} years old.`;
console.log(message);

// Multi-line strings
const multiLine = `
    This is
    a multi-line
    string
`;

// Expression evaluation
console.log(`Sum: ${10 + 20}`); // Sum: 30
```

### 7. What is the difference between `null` and `undefined`?

**Answer:**

- `undefined`: Variable declared but not assigned a value, or property doesn't exist
- `null`: Intentional absence of value, explicitly assigned

**Example:**

```javascript
let a;
console.log(a); // undefined (declared but not initialized)

let b = null;
console.log(b); // null (explicitly set)

let obj = { name: "John" };
console.log(obj.age); // undefined (property doesn't exist)

console.log(typeof undefined); // "undefined"
console.log(typeof null); // "object" (historical bug)
```

### 8. How do you create an array and what are some common array methods?

**Answer:** Arrays can be created using array literals `[]` or the Array constructor. Common methods include `push()`, `pop()`, `shift()`, `unshift()`, `map()`, `filter()`, `reduce()`.

**Example:**

```javascript
const arr = [1, 2, 3, 4, 5];

arr.push(6); // [1, 2, 3, 4, 5, 6]
arr.pop(); // [1, 2, 3, 4, 5]
arr.unshift(0); // [0, 1, 2, 3, 4, 5]
arr.shift(); // [1, 2, 3, 4, 5]

// Length
console.log(arr.length); // 5

// Includes
console.log(arr.includes(3)); // true

// IndexOf
console.log(arr.indexOf(3)); // 2
```

### 9. What are arrow functions?

**Answer:** Arrow functions are a concise syntax for writing functions. They don't have their own `this`, `arguments`, `super`, or `new.target`.

**Example:**

```javascript
// Traditional function
function add(a, b) {
  return a + b;
}

// Arrow function
const addArrow = (a, b) => a + b;

// With one parameter, parentheses are optional
const square = (x) => x * x;

// With multiple statements, use braces
const greet = (name) => {
  const message = `Hello, ${name}!`;
  return message;
};

console.log(addArrow(2, 3)); // 5
console.log(square(4)); // 16
```

### 10. What is the spread operator?

**Answer:** The spread operator `...` expands iterables (arrays, strings, objects) into individual elements.

**Example:**

```javascript
// Array spreading
const arr1 = [1, 2, 3];
const arr2 = [4, 5, 6];
const combined = [...arr1, ...arr2]; // [1, 2, 3, 4, 5, 6]

// Object spreading
const obj1 = { a: 1, b: 2 };
const obj2 = { c: 3, d: 4 };
const merged = { ...obj1, ...obj2 }; // { a: 1, b: 2, c: 3, d: 4 }

// Function arguments
const numbers = [1, 2, 3, 4, 5];
console.log(Math.max(...numbers)); // 5

// Copying arrays
const original = [1, 2, 3];
const copy = [...original];
```

### 11. What is destructuring?

**Answer:** Destructuring is a syntax for extracting values from arrays or properties from objects into distinct variables.

**Example:**

```javascript
// Array destructuring
const [a, b, c] = [1, 2, 3];
console.log(a, b, c); // 1 2 3

// Object destructuring
const person = { name: "John", age: 30, city: "NYC" };
const { name, age } = person;
console.log(name, age); // John 30

// With different variable names
const { name: personName } = person;
console.log(personName); // John

// With default values
const { country = "USA" } = person;
console.log(country); // USA

// Nested destructuring
const user = { id: 1, profile: { username: "john_doe" } };
const {
  profile: { username },
} = user;
console.log(username); // john_doe
```

### 12. What is a callback function?

**Answer:** A callback is a function passed as an argument to another function, to be executed later.

**Example:**

```javascript
// Simple callback
function greet(name, callback) {
  console.log(`Hello, ${name}!`);
  callback();
}

greet("Alice", function () {
  console.log("Callback executed!");
});

// Array methods with callbacks
const numbers = [1, 2, 3, 4, 5];
numbers.forEach(function (num) {
  console.log(num * 2);
});

// Async callback (setTimeout)
setTimeout(function () {
  console.log("This runs after 1 second");
}, 1000);
```

### 13. What is the difference between `for...in` and `for...of`?

**Answer:**

- `for...in`: Iterates over enumerable property names (keys) of an object
- `for...of`: Iterates over iterable values (arrays, strings, maps, sets)

**Example:**

```javascript
const array = ["a", "b", "c"];

// for...in - iterates over indices
for (let index in array) {
  console.log(index); // "0", "1", "2" (strings)
}

// for...of - iterates over values
for (let value of array) {
  console.log(value); // "a", "b", "c"
}

// for...in with objects
const obj = { x: 1, y: 2, z: 3 };
for (let key in obj) {
  console.log(key, obj[key]); // x 1, y 2, z 3
}
```

### 14. How do you create an object in JavaScript?

**Answer:** Objects can be created using object literals, constructors, `Object.create()`, or ES6 classes.

**Example:**

```javascript
// Object literal
const obj1 = {
  name: "John",
  age: 30,
  greet: function () {
    console.log(`Hello, I'm ${this.name}`);
  },
};

// Constructor function
function Person(name, age) {
  this.name = name;
  this.age = age;
}
const obj2 = new Person("Jane", 25);

// Object.create()
const proto = {
  greet: function () {
    console.log("Hi");
  },
};
const obj3 = Object.create(proto);

// ES6 Class
class Animal {
  constructor(name) {
    this.name = name;
  }
}
const obj4 = new Animal("Dog");
```

### 15. What are default parameters?

**Answer:** Default parameters allow function parameters to have default values if no value or `undefined` is passed.

**Example:**

```javascript
// Traditional approach
function greet1(name) {
  name = name || "Guest";
  console.log(`Hello, ${name}!`);
}

// ES6 default parameters
function greet2(name = "Guest") {
  console.log(`Hello, ${name}!`);
}

greet2(); // Hello, Guest!
greet2("Alice"); // Hello, Alice!

// With multiple defaults
function createUser(name = "Anonymous", role = "user", active = true) {
  return { name, role, active };
}

console.log(createUser()); // { name: "Anonymous", role: "user", active: true }
console.log(createUser("John", "admin")); // { name: "John", role: "admin", active: true }
```

### 16. What is the rest parameter?

**Answer:** The rest parameter `...` allows a function to accept an indefinite number of arguments as an array.

**Example:**

```javascript
// Sum all numbers
function sum(...numbers) {
  return numbers.reduce((total, num) => total + num, 0);
}

console.log(sum(1, 2, 3)); // 6
console.log(sum(1, 2, 3, 4, 5)); // 15

// Mix regular and rest parameters
function greet(greeting, ...names) {
  return `${greeting}, ${names.join(" and ")}!`;
}

console.log(greet("Hello", "Alice", "Bob", "Charlie"));
// "Hello, Alice and Bob and Charlie!"
```

### 17. What is the ternary operator?

**Answer:** The ternary operator is a concise way to write conditional expressions: `condition ? valueIfTrue : valueIfFalse`.

**Example:**

```javascript
const age = 20;
const status = age >= 18 ? "adult" : "minor";
console.log(status); // "adult"

// Nested ternary
const score = 85;
const grade = score >= 90 ? "A" : score >= 80 ? "B" : score >= 70 ? "C" : "F";
console.log(grade); // "B"

// In function
function getDiscount(isMember) {
  return isMember ? 0.1 : 0;
}

console.log(getDiscount(true)); // 0.1
console.log(getDiscount(false)); // 0
```

### 18. What are the different ways to declare a function?

**Answer:** Functions can be declared using function declarations, function expressions, arrow functions, and method shorthand.

**Example:**

```javascript
// Function declaration
function greet1() {
  return "Hello";
}

// Function expression
const greet2 = function () {
  return "Hello";
};

// Arrow function
const greet3 = () => "Hello";

// Named function expression
const greet4 = function namedGreet() {
  return "Hello";
};

// Method shorthand in object
const obj = {
  greet5() {
    return "Hello";
  },
};

// Constructor function
function Person(name) {
  this.name = name;
}
```

### 19. What is `typeof` operator?

**Answer:** The `typeof` operator returns a string indicating the type of the operand.

**Example:**

```javascript
console.log(typeof 42); // "number"
console.log(typeof "hello"); // "string"
console.log(typeof true); // "boolean"
console.log(typeof undefined); // "undefined"
console.log(typeof null); // "object" (known bug)
console.log(typeof {}); // "object"
console.log(typeof []); // "object"
console.log(typeof function () {}); // "function"
console.log(typeof Symbol()); // "symbol"
console.log(typeof 123n); // "bigint"

// Checking before using
if (typeof variable !== "undefined") {
  console.log(variable);
}
```

### 20. What are logical operators?

**Answer:** JavaScript has three logical operators: `&&` (AND), `||` (OR), and `!` (NOT). They use short-circuit evaluation.

**Example:**

```javascript
// AND (&&) - returns first falsy or last value
console.log(true && true); // true
console.log(true && false); // false
console.log("Hi" && "Bye"); // "Bye"
console.log(0 && "Hello"); // 0

// OR (||) - returns first truthy or last value
console.log(false || true); // true
console.log(false || false); // false
console.log("" || "Default"); // "Default"
console.log("Hi" || "Bye"); // "Hi"

// NOT (!)
console.log(!true); // false
console.log(!0); // true
console.log(!""); // true

// Practical use
const user = null;
const defaultUser = user || { name: "Guest" };
```

## Intermediate Level (Questions 21-40)

### 21. What is a closure?

**Answer:** A closure is a function that has access to variables in its outer (enclosing) lexical scope, even after the outer function has returned.

**Example:**

```javascript
function outer() {
  let counter = 0;

  return function inner() {
    counter++;
    return counter;
  };
}

const increment = outer();
console.log(increment()); // 1
console.log(increment()); // 2
console.log(increment()); // 3

// Private variables
function createCounter() {
  let count = 0;
  return {
    increment: () => ++count,
    decrement: () => --count,
    getCount: () => count,
  };
}

const counter = createCounter();
console.log(counter.increment()); // 1
console.log(counter.getCount()); // 1
```

### 22. What is the `this` keyword?

**Answer:** `this` refers to the context in which a function is executed. Its value depends on how the function is called.

**Example:**

```javascript
// Global context
console.log(this); // Window (in browser) or global (in Node)

// Object method
const obj = {
  name: "John",
  greet: function () {
    console.log(this.name);
  },
};
obj.greet(); // "John"

// Arrow functions don't have their own this
const obj2 = {
  name: "Jane",
  greet: () => {
    console.log(this.name); // undefined (inherits from parent scope)
  },
};

// Explicit binding
function introduce() {
  console.log(`I'm ${this.name}`);
}
const person = { name: "Alice" };
introduce.call(person); // "I'm Alice"
introduce.apply(person); // "I'm Alice"
const boundIntroduce = introduce.bind(person);
boundIntroduce(); // "I'm Alice"
```

### 23. What are the `map()`, `filter()`, and `reduce()` methods?

**Answer:**

- `map()`: Creates a new array by transforming each element
- `filter()`: Creates a new array with elements that pass a test
- `reduce()`: Reduces array to a single value

**Example:**

```javascript
const numbers = [1, 2, 3, 4, 5];

// map - transform each element
const doubled = numbers.map((num) => num * 2);
console.log(doubled); // [2, 4, 6, 8, 10]

// filter - keep elements that pass test
const evens = numbers.filter((num) => num % 2 === 0);
console.log(evens); // [2, 4]

// reduce - accumulate to single value
const sum = numbers.reduce((acc, num) => acc + num, 0);
console.log(sum); // 15

// Chaining
const result = numbers
  .filter((num) => num > 2)
  .map((num) => num * 2)
  .reduce((acc, num) => acc + num, 0);
console.log(result); // 24
```

### 24. What is a Promise?

**Answer:** A Promise is an object representing the eventual completion or failure of an asynchronous operation.

**Example:**

```javascript
// Creating a promise
const myPromise = new Promise((resolve, reject) => {
  const success = true;
  setTimeout(() => {
    if (success) {
      resolve("Operation successful!");
    } else {
      reject("Operation failed!");
    }
  }, 1000);
});

// Using a promise
myPromise
  .then((result) => console.log(result))
  .catch((error) => console.error(error))
  .finally(() => console.log("Done!"));

// Practical example
function fetchUser(id) {
  return new Promise((resolve, reject) => {
    setTimeout(() => {
      if (id > 0) {
        resolve({ id, name: "John" });
      } else {
        reject("Invalid ID");
      }
    }, 1000);
  });
}

fetchUser(1).then((user) => console.log(user));
```

### 25. What is async/await?

**Answer:** `async/await` is syntactic sugar for working with Promises, making asynchronous code look synchronous.

**Example:**

```javascript
// Function that returns a promise
function delay(ms) {
  return new Promise((resolve) => setTimeout(resolve, ms));
}

// Using async/await
async function fetchData() {
  console.log("Fetching...");
  await delay(1000);
  console.log("Data fetched!");
  return { id: 1, name: "John" };
}

// Calling async function
fetchData().then((data) => console.log(data));

// Error handling with try/catch
async function fetchUserWithErrorHandling(id) {
  try {
    await delay(1000);
    if (id <= 0) throw new Error("Invalid ID");
    return { id, name: "John" };
  } catch (error) {
    console.error("Error:", error.message);
    return null;
  }
}

// Multiple async operations
async function fetchMultiple() {
  const user = await fetchData();
  const posts = await fetchData();
  return { user, posts };
}
```

### 26. What is the event loop?

**Answer:** The event loop is the mechanism that handles asynchronous operations in JavaScript by managing the call stack, callback queue, and microtask queue.

**Example:**

```javascript
console.log("1: Start");

setTimeout(() => {
  console.log("2: Timeout");
}, 0);

Promise.resolve().then(() => {
  console.log("3: Promise");
});

console.log("4: End");

// Output order:
// 1: Start
// 4: End
// 3: Promise (microtasks run first)
// 2: Timeout (macrotasks run after)

// Demonstration
function example() {
  console.log("A");

  setTimeout(() => console.log("B"), 0);

  Promise.resolve()
    .then(() => console.log("C"))
    .then(() => console.log("D"));

  console.log("E");
}
// Output: A, E, C, D, B
```

### 27. What is prototypal inheritance?

**Answer:** JavaScript uses prototypal inheritance where objects can inherit properties and methods from other objects through the prototype chain.

**Example:**

```javascript
// Constructor function
function Animal(name) {
  this.name = name;
}

Animal.prototype.speak = function () {
  console.log(`${this.name} makes a sound`);
};

function Dog(name, breed) {
  Animal.call(this, name);
  this.breed = breed;
}

// Inherit from Animal
Dog.prototype = Object.create(Animal.prototype);
Dog.prototype.constructor = Dog;

Dog.prototype.bark = function () {
  console.log(`${this.name} barks!`);
};

const dog = new Dog("Rex", "Labrador");
dog.speak(); // "Rex makes a sound"
dog.bark(); // "Rex barks!"

// Checking prototype chain
console.log(dog instanceof Dog); // true
console.log(dog instanceof Animal); // true
```

### 28. What are ES6 classes?

**Answer:** ES6 classes are syntactic sugar over JavaScript's prototypal inheritance, providing a cleaner syntax for creating objects and inheritance.

**Example:**

```javascript
class Person {
  constructor(name, age) {
    this.name = name;
    this.age = age;
  }

  greet() {
    return `Hello, I'm ${this.name}`;
  }

  static createAnonymous() {
    return new Person("Anonymous", 0);
  }
}

class Employee extends Person {
  constructor(name, age, role) {
    super(name, age);
    this.role = role;
  }

  work() {
    return `${this.name} is working as ${this.role}`;
  }
}

const emp = new Employee("John", 30, "Developer");
console.log(emp.greet()); // "Hello, I'm John"
console.log(emp.work()); // "John is working as Developer"

const anon = Person.createAnonymous();
console.log(anon.name); // "Anonymous"
```

### 29. What is the difference between `call()`, `apply()`, and `bind()`?

**Answer:** All three are used to set the `this` context:

- `call()`: Invokes function with specified `this` and arguments
- `apply()`: Like `call()` but takes arguments as an array
- `bind()`: Returns a new function with specified `this`

**Example:**

```javascript
function greet(greeting, punctuation) {
  return `${greeting}, ${this.name}${punctuation}`;
}

const person = { name: "John" };

// call - arguments individually
console.log(greet.call(person, "Hello", "!"));
// "Hello, John!"

// apply - arguments as array
console.log(greet.apply(person, ["Hi", "."]));
// "Hi, John."

// bind - returns new function
const boundGreet = greet.bind(person);
console.log(boundGreet("Hey", "?"));
// "Hey, John?"

// Partial application with bind
const sayHello = greet.bind(person, "Hello");
console.log(sayHello("!"));
// "Hello, John!"
```

### 30. What is object destructuring with rest properties?

**Answer:** Rest properties in object destructuring collect remaining properties into a new object.

**Example:**

```javascript
const user = {
  id: 1,
  name: "John",
  age: 30,
  email: "john@example.com",
  city: "NYC",
};

// Extract specific properties, rest into 'others'
const { id, name, ...others } = user;
console.log(id); // 1
console.log(name); // "John"
console.log(others); // { age: 30, email: "john@example.com", city: "NYC" }

// Useful for excluding properties
const { password, ...publicUser } = {
  id: 1,
  name: "John",
  password: "secret123",
};
console.log(publicUser); // { id: 1, name: "John" }

// In function parameters
function createUser({ name, age, ...extra }) {
  return {
    name,
    age,
    metadata: extra,
  };
}

const newUser = createUser({
  name: "Alice",
  age: 25,
  city: "LA",
  role: "admin",
});
console.log(newUser);
// { name: "Alice", age: 25, metadata: { city: "LA", role: "admin" } }
```

### 31. What is a higher-order function?

**Answer:** A higher-order function is a function that takes other functions as arguments or returns a function.

**Example:**

```javascript
// Function that takes a function as argument
function repeat(n, action) {
  for (let i = 0; i < n; i++) {
    action(i);
  }
}

repeat(3, console.log); // 0, 1, 2

// Function that returns a function
function multiplier(factor) {
  return function (number) {
    return number * factor;
  };
}

const double = multiplier(2);
const triple = multiplier(3);
console.log(double(5)); // 10
console.log(triple(5)); // 15

// Array methods are higher-order functions
const numbers = [1, 2, 3, 4, 5];
const squared = numbers.map((x) => x * x);
console.log(squared); // [1, 4, 9, 16, 25]

// Function composition
const compose = (f, g) => (x) => f(g(x));
const addOne = (x) => x + 1;
const multiplyByTwo = (x) => x * 2;
const addOneThenDouble = compose(multiplyByTwo, addOne);
console.log(addOneThenDouble(3)); // 8
```

### 32. What is `Object.keys()`, `Object.values()`, and `Object.entries()`?

**Answer:** These methods return arrays of an object's keys, values, or key-value pairs respectively.

**Example:**

```javascript
const user = {
  name: "John",
  age: 30,
  city: "NYC",
};

// Object.keys() - returns array of keys
const keys = Object.keys(user);
console.log(keys); // ["name", "age", "city"]

// Object.values() - returns array of values
const values = Object.values(user);
console.log(values); // ["John", 30, "NYC"]

// Object.entries() - returns array of [key, value] pairs
const entries = Object.entries(user);
console.log(entries);
// [["name", "John"], ["age", 30], ["city", "NYC"]]

// Iterating over object
Object.entries(user).forEach(([key, value]) => {
  console.log(`${key}: ${value}`);
});

// Converting back to object
const obj = Object.fromEntries(entries);
console.log(obj); // { name: "John", age: 30, city: "NYC" }
```

### 33. What is the difference between shallow copy and deep copy?

**Answer:**

- Shallow copy: Copies only the first level; nested objects are referenced
- Deep copy: Recursively copies all levels; creates completely independent copy

**Example:**

```javascript
const original = {
  name: "John",
  age: 30,
  address: {
    city: "NYC",
    zip: "10001",
  },
};

// Shallow copy methods
const shallow1 = { ...original };
const shallow2 = Object.assign({}, original);

// Modifying nested object affects both
shallow1.address.city = "LA";
console.log(original.address.city); // "LA" - affected!

// Deep copy using JSON (limitations: no functions, undefined, symbols)
const deep1 = JSON.parse(JSON.stringify(original));
deep1.address.city = "Chicago";
console.log(original.address.city); // "LA" - not affected

// Deep copy using structuredClone (modern browsers)
const deep2 = structuredClone(original);

// Manual deep copy function
function deepCopy(obj) {
  if (obj === null || typeof obj !== "object") return obj;
  const copy = Array.isArray(obj) ? [] : {};
  for (let key in obj) {
    copy[key] = deepCopy(obj[key]);
  }
  return copy;
}
```

### 34. What is the Set data structure?

**Answer:** Set is a collection of unique values. It can store any type of value and maintains insertion order.

**Example:**

```javascript
// Creating a Set
const set = new Set([1, 2, 3, 3, 4, 4, 5]);
console.log(set); // Set(5) { 1, 2, 3, 4, 5 }

// Adding values
set.add(6);
set.add(1); // Duplicate, won't be added
console.log(set.size); // 6

// Checking existence
console.log(set.has(3)); // true
console.log(set.has(10)); // false

// Deleting values
set.delete(2);
console.log(set.has(2)); // false

// Iterating
set.forEach((value) => console.log(value));

for (let value of set) {
  console.log(value);
}

// Converting to array
const uniqueArray = [...set];

// Removing duplicates from array
const numbers = [1, 2, 2, 3, 3, 4, 5, 5];
const unique = [...new Set(numbers)];
console.log(unique); // [1, 2, 3, 4, 5]

// Clear all values
set.clear();
```

### 35. What is the Map data structure?

**Answer:** Map is a collection of key-value pairs where keys can be any type (unlike objects where keys are strings/symbols).

**Example:**

```javascript
// Creating a Map
const map = new Map();

// Setting values
map.set("name", "John");
map.set("age", 30);
map.set(true, "boolean key");
map.set({ id: 1 }, "object key");

// Getting values
console.log(map.get("name")); // "John"
console.log(map.get("age")); // 30

// Checking existence
console.log(map.has("name")); // true
console.log(map.has("email")); // false

// Size
console.log(map.size); // 4

// Deleting
map.delete("age");

// Iterating
map.forEach((value, key) => {
  console.log(`${key}: ${value}`);
});

// Using for...of
for (let [key, value] of map) {
  console.log(`${key}: ${value}`);
}

// Getting keys, values, entries
console.log([...map.keys()]);
console.log([...map.values()]);
console.log([...map.entries()]);

// Initialize with array
const map2 = new Map([
  ["name", "Alice"],
  ["age", 25],
]);
```

### 36. What is the `try...catch` statement?

**Answer:** `try...catch` is used for error handling. Code in `try` block is executed, and if an error occurs, `catch` block handles it.

**Example:**

```javascript
// Basic try-catch
try {
  const result = riskyOperation();
  console.log(result);
} catch (error) {
  console.error("An error occurred:", error.message);
}

// With finally
try {
  console.log("Trying...");
  throw new Error("Something went wrong!");
} catch (error) {
  console.error("Caught:", error.message);
} finally {
  console.log("This always runs");
}

// Nested try-catch
try {
  try {
    JSON.parse("invalid json");
  } catch (innerError) {
    console.log("Inner error");
    throw new Error("Re-throwing");
  }
} catch (outerError) {
  console.log("Outer error");
}

// Custom errors
class ValidationError extends Error {
  constructor(message) {
    super(message);
    this.name = "ValidationError";
  }
}

function validateAge(age) {
  if (age < 0) {
    throw new ValidationError("Age cannot be negative");
  }
}

try {
  validateAge(-5);
} catch (error) {
  if (error instanceof ValidationError) {
    console.log("Validation failed:", error.message);
  }
}
```

### 37. What is the `fetch()` API?

**Answer:** `fetch()` is a modern API for making HTTP requests. It returns a Promise that resolves to the Response object.

**Example:**

```javascript
// Basic GET request
fetch("https://api.example.com/users")
  .then((response) => response.json())
  .then((data) => console.log(data))
  .catch((error) => console.error("Error:", error));

// With async/await
async function fetchUsers() {
  try {
    const response = await fetch("https://api.example.com/users");
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }
    const data = await response.json();
    console.log(data);
  } catch (error) {
    console.error("Error:", error);
  }
}

// POST request
async function createUser(userData) {
  try {
    const response = await fetch("https://api.example.com/users", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify(userData),
    });
    const data = await response.json();
    return data;
  } catch (error) {
    console.error("Error:", error);
  }
}

// Usage
createUser({ name: "John", age: 30 });
```

### 38. What is the nullish coalescing operator (`??`)?

**Answer:** The `??` operator returns the right operand when the left is `null` or `undefined`, unlike `||` which returns right operand for any falsy value.

**Example:**

```javascript
// Difference between || and ??
const value1 = 0 || 10;
console.log(value1); // 10 (0 is falsy)

const value2 = 0 ?? 10;
console.log(value2); // 0 (0 is not null/undefined)

// Practical examples
const user = {
  name: "John",
  age: 0,
  city: null,
};

// Using ||
console.log(user.age || 18); // 18 (wrong! age is 0)
console.log(user.city || "NYC"); // "NYC" (correct)

// Using ??
console.log(user.age ?? 18); // 0 (correct!)
console.log(user.city ?? "NYC"); // "NYC" (correct)

// With undefined
const config = {
  timeout: undefined,
  retry: null,
  debug: false,
};

console.log(config.timeout ?? 5000); // 5000
console.log(config.retry ?? 3); // 3
console.log(config.debug ?? true); // false (not null/undefined)
```

### 39. What is optional chaining (`?.`)?

**Answer:** Optional chaining `?.` safely accesses nested properties without throwing an error if a reference is `null` or `undefined`.

**Example:**

```javascript
const user = {
  name: "John",
  address: {
    street: "123 Main St",
    city: "NYC",
  },
};

// Without optional chaining
// console.log(user.profile.bio); // Error: Cannot read property 'bio' of undefined

// With optional chaining
console.log(user.profile?.bio); // undefined (no error)
console.log(user.address?.city); // "NYC"

// Deep nesting
console.log(user.profile?.settings?.theme); // undefined

// With function calls
const obj = {
  method: function () {
    return "Hello";
  },
};

console.log(obj.method?.()); // "Hello"
console.log(obj.missing?.()); // undefined (no error)

// With arrays
const users = null;
console.log(users?.[0]); // undefined (no error)

// Combining with nullish coalescing
const theme = user.profile?.settings?.theme ?? "light";
console.log(theme); // "light"
```

### 40. What is the difference between synchronous and asynchronous code?

**Answer:**

- Synchronous: Code executes line by line, blocking execution
- Asynchronous: Non-blocking operations; code continues while waiting for operation to complete

**Example:**

```javascript
// Synchronous example
console.log("1: Start");
console.log("2: Middle");
console.log("3: End");
// Output: 1, 2, 3 (in order)

// Asynchronous example
console.log("1: Start");

setTimeout(() => {
  console.log("2: Async operation");
}, 1000);

console.log("3: End");
// Output: 1, 3, 2 (async runs later)

// Synchronous function (blocking)
function syncOperation() {
  let sum = 0;
  for (let i = 0; i < 1000000000; i++) {
    sum += i;
  }
  return sum;
}

console.log("Before sync");
const result = syncOperation(); // Blocks here
console.log("After sync");

// Asynchronous function (non-blocking)
function asyncOperation() {
  return new Promise((resolve) => {
    setTimeout(() => {
      resolve("Done");
    }, 1000);
  });
}

console.log("Before async");
asyncOperation().then((result) => console.log(result));
console.log("After async"); // Doesn't wait
```

## Mid-Advanced Level (Questions 41-50)

### 41. What is currying?

**Answer:** Currying is the technique of converting a function that takes multiple arguments into a sequence of functions that each take a single argument.

**Example:**

```javascript
// Regular function
function add(a, b, c) {
  return a + b + c;
}
console.log(add(1, 2, 3)); // 6

// Curried function
function curriedAdd(a) {
  return function (b) {
    return function (c) {
      return a + b + c;
    };
  };
}
console.log(curriedAdd(1)(2)(3)); // 6

// Arrow function version
const curriedAddArrow = (a) => (b) => (c) => a + b + c;
console.log(curriedAddArrow(1)(2)(3)); // 6

// Partial application
const addOne = curriedAdd(1);
const addOneAndTwo = addOne(2);
console.log(addOneAndTwo(3)); // 6

// Practical example: logging with context
const log = (level) => (message) => (timestamp) =>
  `[${timestamp}] [${level}] ${message}`;

const errorLog = log("ERROR");
const errorLogNow = errorLog("Something went wrong");
console.log(errorLogNow(new Date().toISOString()));

// Generic curry function
function curry(fn) {
  return function curried(...args) {
    if (args.length >= fn.length) {
      return fn.apply(this, args);
    } else {
      return function (...args2) {
        return curried.apply(this, args.concat(args2));
      };
    }
  };
}

const sum = (a, b, c) => a + b + c;
const curriedSum = curry(sum);
console.log(curriedSum(1)(2)(3)); // 6
console.log(curriedSum(1, 2)(3)); // 6
console.log(curriedSum(1)(2, 3)); // 6
```

### 42. What is memoization?

**Answer:** Memoization is an optimization technique that caches function results based on inputs, avoiding expensive recalculations.

**Example:**

```javascript
// Without memoization (slow for large numbers)
function fibonacci(n) {
  if (n <= 1) return n;
  return fibonacci(n - 1) + fibonacci(n - 2);
}

// With memoization
function memoizedFibonacci() {
  const cache = {};

  return function fib(n) {
    if (n in cache) {
      return cache[n];
    }

    if (n <= 1) {
      return n;
    }

    cache[n] = fib(n - 1) + fib(n - 2);
    return cache[n];
  };
}

const fib = memoizedFibonacci();
console.log(fib(40)); // Much faster!

// Generic memoize function
function memoize(fn) {
  const cache = {};

  return function (...args) {
    const key = JSON.stringify(args);
    if (key in cache) {
      console.log("From cache");
      return cache[key];
    }

    console.log("Calculating...");
    const result = fn.apply(this, args);
    cache[key] = result;
    return result;
  };
}

// Usage
const expensiveOperation = (a, b) => {
  // Simulate expensive calculation
  return a * b;
};

const memoizedOp = memoize(expensiveOperation);
console.log(memoizedOp(5, 10)); // Calculating... 50
console.log(memoizedOp(5, 10)); // From cache 50
```

### 43. What is a generator function?

**Answer:** Generator functions can pause execution and resume later, yielding multiple values over time. They're defined with `function*` and use `yield`.

**Example:**

```javascript
// Basic generator
function* numberGenerator() {
  yield 1;
  yield 2;
  yield 3;
}

const gen = numberGenerator();
console.log(gen.next()); // { value: 1, done: false }
console.log(gen.next()); // { value: 2, done: false }
console.log(gen.next()); // { value: 3, done: false }
console.log(gen.next()); // { value: undefined, done: true }

// Generator with loop
function* infiniteSequence() {
  let i = 0;
  while (true) {
    yield i++;
  }
}

const sequence = infiniteSequence();
console.log(sequence.next().value); // 0
console.log(sequence.next().value); // 1
console.log(sequence.next().value); // 2

// Iterating with for...of
function* rangeGenerator(start, end) {
  for (let i = start; i <= end; i++) {
    yield i;
  }
}

for (let num of rangeGenerator(1, 5)) {
  console.log(num); // 1, 2, 3, 4, 5
}

// Generator with input
function* fibonacci() {
  let [prev, curr] = [0, 1];
  while (true) {
    yield curr;
    [prev, curr] = [curr, prev + curr];
  }
}

const fib = fibonacci();
console.log(fib.next().value); // 1
console.log(fib.next().value); // 1
console.log(fib.next().value); // 2
console.log(fib.next().value); // 3
console.log(fib.next().value); // 5

// Practical use: ID generator
function* idGenerator() {
  let id = 1;
  while (true) {
    yield id++;
  }
}

const getId = idGenerator();
console.log(getId.next().value); // 1
console.log(getId.next().value); // 2
```

### 44. What is a Proxy in JavaScript?

**Answer:** A Proxy creates a wrapper around an object, allowing you to intercept and customize operations like property access, assignment, function calls, etc.

**Example:**

```javascript
// Basic proxy
const target = {
  message: "Hello",
};

const handler = {
  get: function (obj, prop) {
    console.log(`Getting ${prop}`);
    return prop in obj ? obj[prop] : "Property not found";
  },
  set: function (obj, prop, value) {
    console.log(`Setting ${prop} to ${value}`);
    obj[prop] = value;
    return true;
  },
};

const proxy = new Proxy(target, handler);
console.log(proxy.message); // Getting message, "Hello"
proxy.message = "Hi"; // Setting message to Hi
console.log(proxy.missing); // Getting missing, "Property not found"

// Validation with proxy
const validatedUser = new Proxy(
  {},
  {
    set(obj, prop, value) {
      if (prop === "age") {
        if (!Number.isInteger(value)) {
          throw new TypeError("Age must be an integer");
        }
        if (value < 0) {
          throw new RangeError("Age must be positive");
        }
      }
      obj[prop] = value;
      return true;
    },
  }
);

validatedUser.age = 25; // OK
// validatedUser.age = -5; // Error: Age must be positive

// Array negative indexing
function createArrayWithNegativeIndex(arr) {
  return new Proxy(arr, {
    get(target, prop) {
      const index = Number(prop);
      if (index < 0) {
        return target[target.length + index];
      }
      return target[prop];
    },
  });
}

const arr = createArrayWithNegativeIndex([1, 2, 3, 4, 5]);
console.log(arr[-1]); // 5
console.log(arr[-2]); // 4
```

### 45. What is the `Symbol` type?

**Answer:** Symbol is a primitive type that creates unique, immutable identifiers. Often used for object property keys to avoid naming conflicts.

**Example:**

```javascript
// Creating symbols
const sym1 = Symbol();
const sym2 = Symbol("description");
const sym3 = Symbol("description");

console.log(sym2 === sym3); // false (each symbol is unique)
console.log(typeof sym1); // "symbol"

// Symbols as object keys
const id = Symbol("id");
const user = {
  name: "John",
  [id]: 123,
};

console.log(user[id]); // 123
console.log(user.id); // undefined (not the same)

// Symbols are hidden from normal iteration
console.log(Object.keys(user)); // ["name"]
console.log(Object.getOwnPropertySymbols(user)); // [Symbol(id)]

// Well-known symbols
const obj = {
  [Symbol.iterator]: function* () {
    yield 1;
    yield 2;
    yield 3;
  },
};

for (let value of obj) {
  console.log(value); // 1, 2, 3
}

// Symbol.for() - global symbol registry
const globalSym1 = Symbol.for("app.id");
const globalSym2 = Symbol.for("app.id");
console.log(globalSym1 === globalSym2); // true

// Getting key from symbol
console.log(Symbol.keyFor(globalSym1)); // "app.id"

// Practical use: private-like properties
const _private = Symbol("private");
class MyClass {
  constructor() {
    this[_private] = "secret";
    this.public = "visible";
  }

  getPrivate() {
    return this[_private];
  }
}

const instance = new MyClass();
console.log(instance.public); // "visible"
console.log(instance.getPrivate()); // "secret"
console.log(instance[_private]); // undefined (symbol not accessible)
```

### 46. What is the Temporal Dead Zone (TDZ)?

**Answer:** TDZ is the period between entering a scope and the variable declaration being processed. Accessing `let` or `const` variables in TDZ throws ReferenceError.

**Example:**

```javascript
// var - no TDZ (hoisted with undefined)
console.log(varVariable); // undefined
var varVariable = 5;

// let - TDZ exists
// console.log(letVariable); // ReferenceError: Cannot access before initialization
let letVariable = 10;

// const - TDZ exists
// console.log(constVariable); // ReferenceError: Cannot access before initialization
const constVariable = 15;

// TDZ in blocks
{
  // TDZ starts
  // console.log(x); // ReferenceError
  // console.log(y); // ReferenceError

  let x = 1; // TDZ ends for x
  const y = 2; // TDZ ends for y

  console.log(x, y); // 1 2
}

// TDZ with default parameters
function test(a = b, b = 2) {
  // TDZ error: 'b' accessed before initialization
  return [a, b];
}
// test(); // ReferenceError

function testCorrect(a = 1, b = a) {
  // OK: 'a' is already initialized
  return [a, b];
}
console.log(testCorrect()); // [1, 1]

// typeof in TDZ
// console.log(typeof undeclaredVar); // "undefined" (no error)
// console.log(typeof declaredLater); // ReferenceError (TDZ)
let declaredLater;
```

### 47. What is `Promise.all()`, `Promise.race()`, `Promise.allSettled()`, and `Promise.any()`?

**Answer:** These are methods for handling multiple promises:

- `Promise.all()`: Waits for all to resolve, rejects if any rejects
- `Promise.race()`: Returns first settled promise
- `Promise.allSettled()`: Waits for all to settle (resolve/reject)
- `Promise.any()`: Returns first resolved promise

**Example:**

```javascript
const delay = (ms, value) =>
  new Promise((resolve) => setTimeout(() => resolve(value), ms));

const rejectDelay = (ms, reason) =>
  new Promise((_, reject) => setTimeout(() => reject(reason), ms));

// Promise.all - all must succeed
Promise.all([
  delay(100, "first"),
  delay(200, "second"),
  delay(300, "third"),
]).then((results) => {
  console.log(results); // ['first', 'second', 'third']
});

// If one rejects, all fails
Promise.all([
  delay(100, "first"),
  rejectDelay(200, "error"),
  delay(300, "third"),
]).catch((error) => {
  console.log("Promise.all failed:", error); // 'error'
});

// Promise.race - first to settle wins
Promise.race([
  delay(100, "fast"),
  delay(200, "medium"),
  delay(300, "slow"),
]).then((result) => {
  console.log(result); // 'fast'
});

// Promise.allSettled - waits for all, never rejects
Promise.allSettled([
  delay(100, "success"),
  rejectDelay(200, "error"),
  delay(300, "also success"),
]).then((results) => {
  console.log(results);
  // [
  //   { status: 'fulfilled', value: 'success' },
  //   { status: 'rejected', reason: 'error' },
  //   { status: 'fulfilled', value: 'also success' }
  // ]
});

// Promise.any - first success wins
Promise.any([
  rejectDelay(100, "error1"),
  delay(200, "success"),
  rejectDelay(300, "error2"),
]).then((result) => {
  console.log(result); // 'success'
});

// If all reject
Promise.any([rejectDelay(100, "error1"), rejectDelay(200, "error2")]).catch(
  (error) => {
    console.log("All failed:", error); // AggregateError
  }
);
```

### 48. What is debouncing and throttling?

**Answer:**

- Debouncing: Delays execution until after a period of inactivity
- Throttling: Limits execution to once per time period

**Example:**

```javascript
// Debounce implementation
function debounce(func, delay) {
  let timeoutId;

  return function (...args) {
    clearTimeout(timeoutId);
    timeoutId = setTimeout(() => {
      func.apply(this, args);
    }, delay);
  };
}

// Usage: search as user types
const searchAPI = (query) => {
  console.log("Searching for:", query);
};

const debouncedSearch = debounce(searchAPI, 300);

// Only the last call executes after 300ms of no calls
debouncedSearch("a");
debouncedSearch("ab");
debouncedSearch("abc"); // Only this executes

// Throttle implementation
function throttle(func, limit) {
  let inThrottle;

  return function (...args) {
    if (!inThrottle) {
      func.apply(this, args);
      inThrottle = true;
      setTimeout(() => {
        inThrottle = false;
      }, limit);
    }
  };
}

// Usage: scroll event
const handleScroll = () => {
  console.log("Scroll position:", window.scrollY);
};

const throttledScroll = throttle(handleScroll, 1000);

// Executes immediately, then at most once per second
// window.addEventListener('scroll', throttledScroll);

// Advanced throttle with trailing call
function advancedThrottle(func, limit) {
  let inThrottle;
  let lastFunc;
  let lastRan;

  return function (...args) {
    if (!inThrottle) {
      func.apply(this, args);
      lastRan = Date.now();
      inThrottle = true;
    } else {
      clearTimeout(lastFunc);
      lastFunc = setTimeout(() => {
        if (Date.now() - lastRan >= limit) {
          func.apply(this, args);
          lastRan = Date.now();
        }
      }, limit - (Date.now() - lastRan));
    }
  };
}
```

### 49. What is the Module Pattern and ES6 Modules?

**Answer:** The Module Pattern encapsulates code for privacy and organization. ES6 modules provide native import/export syntax.

**Example:**

```javascript
// Classic Module Pattern (IIFE)
const Calculator = (function () {
  // Private variables
  let result = 0;

  // Private function
  function log(operation, value) {
    console.log(`${operation}: ${value}`);
  }

  // Public API
  return {
    add(n) {
      result += n;
      log("Added", n);
      return this;
    },
    subtract(n) {
      result -= n;
      log("Subtracted", n);
      return this;
    },
    getResult() {
      return result;
    },
    reset() {
      result = 0;
      return this;
    },
  };
})();

Calculator.add(5).add(3).subtract(2);
console.log(Calculator.getResult()); // 6
// console.log(Calculator.result); // undefined (private)

// ES6 Modules (math.js)
// export const PI = 3.14159;
//
// export function add(a, b) {
//     return a + b;
// }
//
// export function subtract(a, b) {
//     return a - b;
// }
//
// export default class Calculator {
//     constructor() {
//         this.result = 0;
//     }
//
//     add(n) {
//         this.result += n;
//         return this;
//     }
// }

// Using ES6 modules (app.js)
// import Calculator, { PI, add, subtract } from './math.js';
//
// console.log(PI);
// console.log(add(5, 3));
//
// const calc = new Calculator();
// calc.add(10);

// Named exports
// export { add as sum, subtract as diff };

// Re-exporting
// export { add, subtract } from './math.js';
// export * from './math.js';
```

### 50. What is the difference between microtasks and macrotasks in the event loop?

**Answer:**

- Microtasks: Promise callbacks, queueMicrotask(), process.nextTick() - higher priority
- Macrotasks: setTimeout, setInterval, setImmediate, I/O - lower priority

**Example:**

```javascript
console.log("1: Script start");

// Macrotask
setTimeout(() => {
  console.log("2: setTimeout");
}, 0);

// Microtask
Promise.resolve()
  .then(() => {
    console.log("3: Promise 1");
  })
  .then(() => {
    console.log("4: Promise 2");
  });

// Microtask
queueMicrotask(() => {
  console.log("5: queueMicrotask");
});

console.log("6: Script end");

/* Output order:
1: Script start
6: Script end
3: Promise 1
5: queueMicrotask
4: Promise 2
2: setTimeout
*/

// Complex example
console.log("A");

setTimeout(() => {
  console.log("B");
  Promise.resolve().then(() => console.log("C"));
}, 0);

Promise.resolve().then(() => {
  console.log("D");
  setTimeout(() => console.log("E"), 0);
});

Promise.resolve().then(() => console.log("F"));

console.log("G");

/* Output order:
A
G
D
F
B
C
E

Explanation:
1. Synchronous: A, G
2. Microtasks: D, F (D schedules macrotask E)
3. Macrotask: B (schedules microtask C)
4. Microtask: C
5. Macrotask: E
*/

// Practical demonstration
async function processQueue() {
  console.log("Start");

  setTimeout(() => console.log("Timeout 1"), 0);

  await Promise.resolve();
  console.log("After await");

  setTimeout(() => console.log("Timeout 2"), 0);

  await Promise.resolve();
  console.log("After second await");

  console.log("End");
}

processQueue();
console.log("Global end");

/* Output:
Start
Global end
After await
After second await
End
Timeout 1
Timeout 2
*/
```

---

## Summary

These 50 questions cover:

- **Beginner (1-20)**: Data types, variables, operators, basic functions, arrays, objects, template literals
- **Intermediate (21-40)**: Closures, `this`, array methods, promises, async/await, event loop, prototypes, classes, destructuring, spread/rest, higher-order functions
- **Mid-Advanced (41-50)**: Currying, memoization, generators, proxies, symbols, TDZ, promise combinators, debouncing/throttling, modules, microtasks/macrotasks

Each question includes a clear answer and practical code examples to demonstrate the concept.
