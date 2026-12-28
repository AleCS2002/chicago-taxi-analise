# Coleta dos dados de clima de Chicago (novembro de 2017)
import requests
import pandas as pd
from bs4 import BeautifulSoup

url = 'https://practicum-content.s3.us-west-1.amazonaws.com/data-analyst-eng/moved_chicago_weather_2017.html'

req = requests.get(url)
soup = BeautifulSoup(req.text, 'lxml')
table = soup.find('table', attrs={'id': 'weather_records'})
rows = []
for row in table.find_all('tr'):
    cells = row.find_all(['th', 'td'])
    rows.append([cell.text.strip() for cell in cells])
weather_records = pd.DataFrame(rows[1:], columns=rows[0])
print(weather_records)
