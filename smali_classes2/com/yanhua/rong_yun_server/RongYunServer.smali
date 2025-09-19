.class public abstract Lcom/yanhua/rong_yun_server/RongYunServer;
.super Ljava/lang/Object;
.source "RongYunServer.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRongYunServer;


# static fields
.field static instance:Lcom/yanhua/rong_yun_server/RongYunServer;


# instance fields
.field connectParams:Lcom/yanhua/rong_yun_server/RSConnectParams;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;
    .locals 1

    .line 23
    sget-object v0, Lcom/yanhua/rong_yun_server/RongYunServer;->instance:Lcom/yanhua/rong_yun_server/RongYunServer;

    return-object v0
.end method


# virtual methods
.method public abstract getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getAvatarUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getRootUrl()Ljava/lang/String;
.end method
