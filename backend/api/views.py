import pandas as pd
from rest_framework.decorators import api_view
from rest_framework.response import Response


@api_view(['GET'])
def health(request):
    return Response({'status': 'ok', 'service': 'TE API'})


@api_view(['GET'])
def sample(request):
    frame = pd.DataFrame(
        [
            {'name': 'TE', 'stack': 'Django'},
            {'name': 'TE', 'stack': 'React'},
        ]
    )
    return Response({'rows': frame.to_dict(orient='records')})
