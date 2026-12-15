
# Problem 3: Course Prerequisite Management using Graph

from collections import deque


# BFS: Topological Sorting
def learning_order(graph):

    # Calculate indegree
    indegree = {course: 0 for course in graph}

    for course in graph:
        for neighbour in graph[course]:
            indegree[neighbour] += 1

    # Add courses with zero indegree
    queue = deque()

    for course in indegree:
        if indegree[course] == 0:
            queue.append(course)

    order = []

    # Process courses
    while queue:

        course = queue.popleft()
        order.append(course)

        for neighbour in graph[course]:

            indegree[neighbour] -= 1

            if indegree[neighbour] == 0:
                queue.append(neighbour)

    # Check cycle
    if len(order) != len(graph):
        return "Circular prerequisite detected"

    return order


# DFS: Cycle Detection
def has_cycle(graph):

    # 0 = Not visited
    # 1 = Currently exploring
    # 2 = Completely explored

    state = {course: 0 for course in graph}

    def dfs(course):

        if state[course] == 1:
            return True

        if state[course] == 2:
            return False

        state[course] = 1

        for neighbour in graph[course]:

            if dfs(neighbour):
                return True

        state[course] = 2

        return False

    for course in graph:

        if dfs(course):
            return True

    return False


# Main program

graph = {
    "Python": ["FastAPI"],
    "SQL": ["FastAPI"],
    "FastAPI": ["Full Stack"],
    "React": ["Full Stack"],
    "Full Stack": []
}

print("Learning Order:")
print(learning_order(graph))


# Graph containing a cycle

cycle_graph = {
    "Python": ["FastAPI"],
    "FastAPI": ["Full Stack"],
    "Full Stack": ["Python"]
}

print("Circular prerequisite:", has_cycle(cycle_graph))
