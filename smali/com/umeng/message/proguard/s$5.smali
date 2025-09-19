.class Lcom/umeng/message/proguard/s$5;
.super Ljava/lang/Object;
.source "UPushTrackImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/s;->a(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/umeng/message/proguard/s;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/s;Ljava/lang/String;)V
    .locals 0

    .line 377
    iput-object p1, p0, Lcom/umeng/message/proguard/s$5;->b:Lcom/umeng/message/proguard/s;

    iput-object p2, p0, Lcom/umeng/message/proguard/s$5;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, "UTrack"

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 382
    :try_start_0
    iget-object v3, p0, Lcom/umeng/message/proguard/s$5;->b:Lcom/umeng/message/proguard/s;

    invoke-static {v3}, Lcom/umeng/message/proguard/s;->c(Lcom/umeng/message/proguard/s;)Lorg/json/JSONObject;

    move-result-object v3

    new-array v4, v1, [Ljava/lang/Object;

    .line 383
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "trackRegister-->request:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-static {v0, v4}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 384
    iget-object v4, p0, Lcom/umeng/message/proguard/s$5;->b:Lcom/umeng/message/proguard/s;

    invoke-static {v4}, Lcom/umeng/message/proguard/s;->d(Lcom/umeng/message/proguard/s;)Lcom/umeng/message/common/inter/IUTrack;

    move-result-object v4

    iget-object v5, p0, Lcom/umeng/message/proguard/s$5;->a:Ljava/lang/String;

    invoke-interface {v4, v3, v5}, Lcom/umeng/message/common/inter/IUTrack;->trackRegister(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    .line 386
    sput-boolean v2, Lcom/umeng/message/proguard/s;->b:Z

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v2

    .line 387
    invoke-static {v0, v1}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
