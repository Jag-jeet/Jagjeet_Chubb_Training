let salary = 50000;
if (true) {
let salary = 80000;
console.log("Inside block:", salary);}
console.log("Outside block:", salary); 



var salary = 50000;
if (true) {
var salary = 80000;
console.log("Inside block:", salary);}
console.log("Outside block:", salary); 


let employeeName = "Rahul";
let age = 35;
let salary = 65000.50;
let isActive = true;
let manager = null;
let department; I
//Datatypes 
console. log(typeof employeeName);
console. log(typeof age);
console.log(typeof salary);
console. log(typeof isActive);
console.log(typeof manager);
console.log(typeof department);


let value = 100;
console.log(typeof value);

value = "Hello";
console.log(typeof value);

value = true;
console.log(typeof value);


let a = 20;
let b = 10;
console. log(a + b);
console. log(a - b);
console. log(a * b);
console. log(a / b);
console. log(a % b);
console.log(a ** 2);


for (let i = 0; i <= 6; i++) {
  if (i % 2 === 0) {
    console.log(i + " is even");
  } else {
    console.log(i + " is odd");
  }
}


let experience = 18;
if (experience >= 15) {
console. log("Senior Architect");}
else if (experience >= 8) {
console.log("Technical Lead");}
else if (experience >= 3) {
console.log("Software Engineer");}
else
console.log("Junior Developer");


let department = "IT";
switch (department) {
case "IT":
console.log("Information Technology");
break;
case "HR":
console. log(l'Human Resources");
break;
case "Finance":
console. log("Finance Department");
break;
default:
console.log("Invalid Department");


let salary = 75000; //Ternary operator 
let category = salary >= 60000 ? "High Salary" : "Regular Salary";
console. log(category);


for (let i = 1; i <= 10; i++) {
console.log(i);
// While loop equivalent
let i = 1;
while (i <= 10) {
console.log(i);}}
i++:


let i = 1;
do {
console.log(i);
i++:
} while (i <= 10);



function greet() {
console. log("Welcome to Employee Portal");}
greet();


let companyName = "Tech Solutions";
function displayCompany() {
console. log(companyName) ;
displayCompany();}
console. log(companyName) ;


function displayEmployee() {
let employeeName = "Rahul";
console. log(employeeName); }
displayEmployee();
console. log(employeeName); // ReferenceError



if (true) {
let salary = 65000;
const bonus = 10000;

console.log(salary);
console. log (bonus) ;}

console. log(salary); // blockscope