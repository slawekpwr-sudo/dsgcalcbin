.class public abstract Lcom/umeng/message/UTrack;
.super Ljava/lang/Object;
.source "UTrack.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/message/UTrack$ICallBack;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/umeng/message/UTrack;
    .locals 1

    .line 37
    invoke-static {}, Lcom/umeng/message/proguard/s;->a()Lcom/umeng/message/proguard/s;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/umeng/message/UTrack;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 33
    invoke-static {}, Lcom/umeng/message/UTrack;->getInstance()Lcom/umeng/message/UTrack;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract addAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
.end method

.method public abstract deleteAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
.end method

.method public abstract setAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
.end method

.method public abstract trackMfrPushMsgClick(Lcom/umeng/message/entity/UMessage;)V
.end method

.method public trackMiPushMsgClick(Lcom/umeng/message/entity/UMessage;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 52
    invoke-virtual {p0, p1}, Lcom/umeng/message/UTrack;->trackMfrPushMsgClick(Lcom/umeng/message/entity/UMessage;)V

    return-void
.end method

.method public abstract trackMsgArrival(Lcom/umeng/message/entity/UMessage;)V
.end method

.method public abstract trackMsgClick(Lcom/umeng/message/entity/UMessage;)V
.end method

.method public abstract trackMsgDismissed(Lcom/umeng/message/entity/UMessage;)V
.end method

.method public trackMsgShow(Lcom/umeng/message/entity/UMessage;)V
    .locals 1

    const/4 v0, 0x0

    .line 43
    invoke-virtual {p0, p1, v0}, Lcom/umeng/message/UTrack;->trackMsgShow(Lcom/umeng/message/entity/UMessage;Landroid/app/Notification;)V

    return-void
.end method

.method public abstract trackMsgShow(Lcom/umeng/message/entity/UMessage;Landroid/app/Notification;)V
.end method
