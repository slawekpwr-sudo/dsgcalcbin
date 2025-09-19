.class public Lorg/zbus/broker/Broker$BrokerHint;
.super Ljava/lang/Object;
.source "Broker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/broker/Broker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BrokerHint"
.end annotation


# static fields
.field private static final requestIp:Ljava/lang/String;


# instance fields
.field private entry:Ljava/lang/String;

.field private server:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    invoke-static {}, Lorg/zbus/kit/NetKit;->getLocalIp()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/zbus/broker/Broker$BrokerHint;->requestIp:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getEntry()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lorg/zbus/broker/Broker$BrokerHint;->entry:Ljava/lang/String;

    return-object v0
.end method

.method public getRequestIp()Ljava/lang/String;
    .locals 1

    .line 42
    sget-object v0, Lorg/zbus/broker/Broker$BrokerHint;->requestIp:Ljava/lang/String;

    return-object v0
.end method

.method public getServer()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lorg/zbus/broker/Broker$BrokerHint;->server:Ljava/lang/String;

    return-object v0
.end method

.method public setEntry(Ljava/lang/String;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lorg/zbus/broker/Broker$BrokerHint;->entry:Ljava/lang/String;

    return-void
.end method

.method public setServer(Ljava/lang/String;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lorg/zbus/broker/Broker$BrokerHint;->server:Ljava/lang/String;

    return-void
.end method
