const input = require("node:fs")
    .readFileSync("sample.txt", "utf8")
    .trim()
    .split(/\n/)
    .map((str) => parseInt(str, 10));

const counts = new Map(
    Array.from(new Set(input), number => [number, 0])
);

for (const number of input) {
    counts.set(number, counts.get(number) + 1);
}

const result = Array.from(counts)
    // .sort(([, a], [, b]) => b - a) // desc
    .sort(([, a], [, b]) => a - b) // asc
    .slice(0, 3)
    .map(([number]) => number)
    .reduce((a, b) => a * b, 1);

console.log(result);
