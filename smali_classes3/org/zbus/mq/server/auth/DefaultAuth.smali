.class public Lorg/zbus/mq/server/auth/DefaultAuth;
.super Ljava/lang/Object;
.source "DefaultAuth.java"

# interfaces
.implements Lorg/zbus/mq/server/auth/Auth;


# instance fields
.field private accessToken:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 4
    iput-object v0, p0, Lorg/zbus/mq/server/auth/DefaultAuth;->accessToken:Ljava/lang/String;

    if-nez p1, :cond_0

    move-object p1, v0

    .line 9
    :cond_0
    iput-object p1, p0, Lorg/zbus/mq/server/auth/DefaultAuth;->accessToken:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public auth(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    if-nez p2, :cond_0

    const-string p2, ""

    .line 14
    :cond_0
    iget-object p1, p0, Lorg/zbus/mq/server/auth/DefaultAuth;->accessToken:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public setAccessToken(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    const-string p1, ""

    .line 20
    :cond_0
    iput-object p1, p0, Lorg/zbus/mq/server/auth/DefaultAuth;->accessToken:Ljava/lang/String;

    return-void
.end method
