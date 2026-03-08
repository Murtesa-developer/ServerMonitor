CXX = g++
CXXFLAGS = -std=c++11 -Wall -O2
LDFLAGS = -lcurl -lpthread
TARGET = ServerMonitor
SOURCES = system_monitor.cpp

$(TARGET): $(SOURCES)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(SOURCES) $(LDFLAGS)

clean:
	rm -f $(TARGET)

build: $(TARGET)
	mkdir -p build
	rm -rf build/$(TARGET)
	mv $(TARGET) build/

run: $(TARGET)
	./build/$(TARGET)

.PHONY: clean build run