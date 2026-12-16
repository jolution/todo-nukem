export function loadUser(id: string) {
  // TODO: [low] [feature] [perf] Add caching
  // TODO: [high] [fix] [review] Handle empty id to prevent crash [ticket: JIRA-42]
  return fetch(`/api/users/${id}`);
}
