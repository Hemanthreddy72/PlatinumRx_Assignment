def convert_minutes(n):
    hrs = n // 60
    mins = n % 60

    parts = []
    if hrs > 0:
        parts.append(f"{hrs} hr" + ("s" if hrs > 1 else ""))
    if mins > 0:
        parts.append(f"{mins} minute" + ("s" if mins > 1 else ""))

    return " ".join(parts)

minutes = int(input("Enter number of minutes: "))
print(convert_minutes(minutes))