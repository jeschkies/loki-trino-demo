import http from 'k6/http';
import { check } from 'k6';
import { sleep } from 'k6';

export const options = {
  iterations: 10,
};

// The default exported function is gonna be picked up by k6 as the entry point for the test script. It will be executed repeatedly in "iterations" for the whole duration of the test.
export default function () {
  const params = {
    headers: { 'X-Scope-OrgID': '1' },
    redirects: 5,
  };
  const res = http.get('http://localhost:3000/api/v1/todos', params);
  check(res, {
    'is status 200': (r) => r.status === 200,
  });

  // Sleep for 1 second to simulate real-world usage
  sleep(1);
}
