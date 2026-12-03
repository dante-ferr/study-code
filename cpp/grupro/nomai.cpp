#include <iostream>
#include <vector>

typedef unsigned long long int ulint;

using namespace std;

void set_da(int current, vector<vector<int>>*connections, vector<int>*da) {
    da[current] = 1

    for (auto con : connections[current]) {
        set_da(connections[con], connections, da)

        da[current] += connections
    }

    
}

int main() {
    ios_base::sync_with_stdio(false);
    cin.tie(NULL);

    int N; cin >> N;
    vector<vector<int>> connections(N);

    for (int i = 0; i < N; i ++) {
        int a; cin >> a; a-= 1;
        int b; cin >> b; b-= 1;

        connections[a].push_back(b);
        connections[b].push_back(a);
    }

    vector<int> descendants_amounts(N);

}