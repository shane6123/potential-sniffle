# useEffect Cheatsheet

- Runs after render.
- Dependencies array [] controls when it fires.

Example:
```js
useEffect(() => {
  console.log('Mounted');
  return () => console.log('Cleanup');
}, []);
```
