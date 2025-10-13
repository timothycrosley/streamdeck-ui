# RUN THIS WITH docker run -it --net=host --privileged -v /dev/bus/usb:/dev/bus/usb -e DISPLAY=$DISPLAY -v /tmp/.X11-unix:/tmp/.X11-unix streamdeck-ui:latest
FROM python:3.9-slim

ENV LANG=C.UTF-8
ENV DEBIAN_FRONTEND=noninteractive

# System dependencies for PySide2, CairoSVG, evdev, etc.
RUN apt-get update && apt-get install -y \
    gcc \
    build-essential \
    git \
    curl \
    libevdev-dev \
    libglib2.0-0 \
    libgl1 \
    libx11-xcb1 \
    libxcb1 \
    libxcb-xinerama0 \
    libxcb-xinput0 \
    libxkbcommon-x11-0 \
    libxcb-util1 \
    libxcb-render-util0 \
    libdbus-1-3 \
    libfontconfig1 \
    libfreetype6 \
    libxrender1 \
    libxi6 \
    libxcomposite1 \
    libxcursor1 \
    libxdamage1 \
    libxext6 \
    libxfixes3 \
    libxrandr2 \
    libnss3 \
    libcairo2 \
    libpango-1.0-0 \
    libpangocairo-1.0-0 \
    libgdk-pixbuf-xlib-2.0-0 \
    librsvg2-2 \
    libxcb-icccm4 \
    libxcb-image0 \
    libxcb-keysyms1 \
    libxcb-render-util0 \
    libxcb-shape0 \
    libxcb-xinerama0 \
    libxcb-xinput0 \
    libxcb-randr0 \
    libxcb-xfixes0 \
    libxkbcommon-x11-0 \
    libhidapi-libusb0 \
    libusb-1.0-0 \
    libudev-dev \
    && rm -rf /var/lib/apt/lists/*

# Install Poetry
RUN pip install --no-cache-dir poetry

WORKDIR /app
COPY pyproject.toml poetry.lock* ./
RUN poetry install --no-root --no-interaction --no-ansi
RUN poetry run pip install obsws_python
COPY . .
COPY .streamdeck_ui.json /root/


# ENV QT_DEBUG_PLUGINS=1
# ENV QT_X11_NO_MITSHM=1
ENV QT_QPA_PLATFORM_PLUGIN_PATH=/root/.cache/pypoetry/virtualenvs/*/lib/python3.9/site-packages/PySide2/plugins/platforms
CMD ["poetry", "run", "streamdeck"]

