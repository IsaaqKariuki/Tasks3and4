"""
Task 4: A program that does breadth first search(BFS)
and depth first search(DFS) on a graph.
It prints the path from the start node to the goal node if it exists.
"""

from collections import deque

# GRAPH DEFINITION (LABELED, UNWEIGHTED)

graph ={
        'A': ['B', 'F'],
        'B': ['A', 'C', 'D'],
        'C': ['B', 'E'],
        'D': ['B', 'G', 'E'],
        'E': ['D', 'C'],
        'F': ['A'],
        'G': ['D']
}

# BFS IMPLEMENTATION

def bfs(start, goal,graph):
    """Breadth First Search Algorithm
    it uses a queue to explore the nodes level by level.
    returns the first path found from start to goal if it exists, otherwise returns None.
    """

    # Queue stores(node, path_to_node)
    queue = deque([(start, [start])])
    visited = set()  # To keep track of visited nodes

    print("BFS Path from {} to {}:".format(start, goal))
    print ("="*40)

    while queue:
        current_node, path = queue.popleft()

        if current_node == goal:
            print(" -> ".join(path))
            return path

        if current_node not in visited:
            visited.add(current_node)

            for neighbor in graph[current_node]:
                if neighbor not in visited:
                    queue.append((neighbor, path + [neighbor]))

    print("No path found from {} to {}.".format(start, goal))
    return None

# DFS IMPLEMENTATION
def dfs(start, goal, graph):
    """Depth First Search Algorithm
    it uses a stack to explore the nodes as deep as possible before backtracking.
    returns the first path found from start to goal if it exists, otherwise returns None.
    """

    # Stack stores(node, path_to_node)
    stack = [(start, [start])]
    visited = set()  # To keep track of visited nodes

    print("DFS Path from {} to {}:".format(start, goal))
    print ("="*40)

    while stack:
        current_node, path = stack.pop()

        if current_node == goal:
            print(" -> ".join(path))
            return path

        if current_node not in visited:
            visited.add(current_node)

            for neighbor in graph[current_node]:
                if neighbor not in visited:
                    stack.append((neighbor, path + [neighbor]))

    print("No path found from {} to {}.".format(start, goal))
    return None

# MAIN FUNCTION TO TEST BFS AND DFS

if __name__ == "__main__":
    print("Graph Representation:")
    for node, neighbors in graph.items():
        print(f"{node}: {neighbors}")
    start_node = 'A'
    goal_node = 'E'

    bfs(start_node, goal_node, graph)
    print("\n"+"="*40+"\n")
    dfs(start_node, goal_node, graph)






