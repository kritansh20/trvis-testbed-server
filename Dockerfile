FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY TRViS.ReferenceServer/ TRViS.ReferenceServer/
RUN dotnet restore TRViS.ReferenceServer/TRViS.ReferenceServer.csproj
RUN dotnet publish TRViS.ReferenceServer/TRViS.ReferenceServer.csproj -c Release -o /app/publish --no-restore

FROM mcr.microsoft.com/dotnet/runtime:10.0
WORKDIR /app
COPY --from=build /app/publish .
ENV PORT=8080
EXPOSE 8080
ENTRYPOINT ["dotnet", "TRViS.ReferenceServer.dll"]
