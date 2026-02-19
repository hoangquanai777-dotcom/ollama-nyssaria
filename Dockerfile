FROM ollama/ollama
COPY Modelfile /root/.ollama/Modelfile
RUN ollama serve & sleep 10 && ollama create nyssaria -f /root/.ollama/Modelfile
EXPOSE 11434
CMD ["serve"]
