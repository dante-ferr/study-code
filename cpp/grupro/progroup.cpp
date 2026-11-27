#include <iostream>
#include <vector>

using namespace std;

int main()
{
    ios_base::sync_with_stdio(false);
    cin.tie(NULL);

    int q;
    if (!(cin >> q))
        return 0;

    vector<int> numbers(q);
    int sum = 0;

    for (int i = 0; i < q; i++)
    {
        cin >> numbers[i];
        sum += numbers[i];
    }

    int top = sum / 2;
    vector<int> dp(top + 1, 0);
    vector<bool> reachable(top + 1, false);

    dp[0] = 1;
    reachable[0] = true;

    const int MOD = 1e9 + 7;

    for (int i = 0; i < q; i++)
    {
        for (int j = top; j >= numbers[i]; j--)
        {
            if (reachable[j - numbers[i]])
            {
                dp[j] = (dp[j] + dp[j - numbers[i]]) % MOD;
                reachable[j] = true;
            }
        }
    }

    for (int i = top; i > 0; i--)
    {
        if (reachable[i])
        {
            int ans = dp[i];

            if (sum % 2 == 0 && i == sum / 2)
            {
                ans = (1LL * ans * ((MOD + 1) / 2)) % MOD;
            }

            cout << ans << "\n";
            return 0;
        }
    }

    cout << 0 << "\n";
    return 0;
}