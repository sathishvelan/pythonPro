import logging

logging.basicConfig(filename='logs/app.log', level = logging.INFO, format='%(asctime)s || %(levelname)s || %(message)s')

logging.info('This is the Info message')
logging.warning('This is the Warning message')
logging.error('This is the Error Message')
print("Logging completed successfully")