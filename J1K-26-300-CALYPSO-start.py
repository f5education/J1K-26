def instructions():
    try:
        namespace = xc_create_user_and_namespace()
        _, ip_addr_jp_arc2_eu = ec2_start_instance("jp-arc2-eu")
        print(f"DEBUG: instructions(): status = {_}, jp_arc2_eu ip address = {ip_addr_jp_arc2_eu}")
        
    except Exception as e:
        return {
            'statusCode': 500,
            'body': json.dumps({
                'errorMsg': f'ERROR: {str(e)}'
            })
        }

    return {
        'statusCode': 200,
        'body': json.dumps({
            'namespace': namespace,
            'ip_addr_jp_arc2_eu': ip_addr_jp_arc2_eu
        })
    }
