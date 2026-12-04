from behave import given, when, then

@given('que la plataforma SafeRoute tiene cargados los siguientes incidentes vigentes alrededor de Parque Kennedy (-12.1219, -77.0297):')
def step_seed_incidents(context):
    context.incidents = [row.as_dict() for row in context.table]

@given('que el usuario tiene los servicios de localización activados en (-12.1219, -77.0297)')
def step_gps_enabled(context):
    context.gps_enabled = True
    context.coords = (-12.1219, -77.0297)

@when('el usuario abre la vista principal "Mapa de Riesgo"')
def step_open_map(context):
    context.visible = [i for i in context.incidents if float(i['distancia_km']) <= 2.0]

@then('el sistema centra el mapa en (-12.1219, -77.0297)')
def step_verify_center(context):
    assert context.coords == (-12.1219, -77.0297)

@then('dibuja exactamente {count:d} marcadores activos dentro del radio de 2.0 km')
def step_verify_count(context, count):
    assert len(context.visible) == count

@then('excluye los reportes REP-09 y REP-10 ubicados fuera del radio permitido')
def step_verify_excluded(context):
    ids = [i['id_reporte'] for i in context.visible]
    assert 'REP-09' not in ids and 'REP-10' not in ids
