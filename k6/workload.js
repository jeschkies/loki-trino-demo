import http from 'k6/http';
import { check, sleep } from 'k6';
import { vu } from 'k6/execution';

export const options = {
  vus: 10,
  iterations: 10,
};

// The default exported function is gonna be picked up by k6 as the entry point for the test script. It will be executed repeatedly in "iterations" for the whole duration of the test.
export default function () {
  const endpoint = __ENV.ENDPOINT || 'http://localhost:3000/api/v1/todos';
  const numberOfUsers = __ENV.NUMBER_OF_USERS || 1;

  const user = vu.idInTest % numberOfUsers + 1;
  const params = {
    headers: { 'X-Scope-OrgID': user.toString() },
    redirects: 5,
  };
  const res = http.get(endpoint, params);
  check(res, {
    'is status 200': (r) => r.status === 200,
  });

  // Sleep following a zipf distribution - one user waits much longer than others
  const maxWait = 10; // Max wait of 10s
  const minWait = 0.05; // Min wait of 50ms
  
  // Use user ID to determine wait time - user 1 waits longest
  const waitTime = user === 1 
    ? maxWait 
    : maxWait / Math.pow(user, 2) + minWait; // Zipf-like distribution
  
  sleep(waitTime);
}
