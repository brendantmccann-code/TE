from rest_framework.test import APITestCase


class ApiTests(APITestCase):
    def test_health(self):
        response = self.client.get('/api/health/')
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.json()['status'], 'ok')

    def test_sample_uses_pandas(self):
        response = self.client.get('/api/sample/')
        self.assertEqual(response.status_code, 200)
        rows = response.json()['rows']
        self.assertEqual(len(rows), 2)
        self.assertEqual({row['stack'] for row in rows}, {'Django', 'React'})
