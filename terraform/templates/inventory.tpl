[web_frontend]
web-frontend ansible_host=${web_frontend_public_ip} ansible_host_private=${web_frontend_private_ip} ansible_user=ubuntu ansible_port=22

[web_frontend:vars]
ansible_ssh_private_key_file=terraform/${external_key}

[video_streamer]
video-streamer ansible_host=${video_streamer_private_ip} ansible_user=ubuntu ansible_port=22 ansible_ssh_common_args='-o ProxyCommand="ssh -i terraform/${external_key} -W %h:%p -q ubuntu@${web_frontend_public_ip}"'

[video_streamer:vars]
ansible_ssh_private_key_file=terraform/${internal_key}

[all:vars]
domain=${domain}
ansible_python_interpreter=auto_silent
