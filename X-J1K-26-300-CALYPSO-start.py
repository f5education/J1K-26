def instructions():
    try:
        namespace = xc_create_user_and_namespace()
        _, ip_addr_jp_jp-arc2-eu = ec2_start_instance("jp-arc2-eu")
        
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
            'ip_addr_jp-arc2-eu': ip_addr_jp-arc2-eu
        })
    }
