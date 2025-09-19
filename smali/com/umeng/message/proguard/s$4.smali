.class Lcom/umeng/message/proguard/s$4;
.super Ljava/lang/Object;
.source "UPushTrackImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/s;->b(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/message/proguard/s;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/s;)V
    .locals 0

    .line 348
    iput-object p1, p0, Lcom/umeng/message/proguard/s$4;->a:Lcom/umeng/message/proguard/s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 352
    :try_start_0
    iget-object v0, p0, Lcom/umeng/message/proguard/s$4;->a:Lcom/umeng/message/proguard/s;

    invoke-static {v0}, Lcom/umeng/message/proguard/s;->d(Lcom/umeng/message/proguard/s;)Lcom/umeng/message/common/inter/IUTrack;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/message/proguard/s$4;->a:Lcom/umeng/message/proguard/s;

    invoke-static {v1}, Lcom/umeng/message/proguard/s;->c(Lcom/umeng/message/proguard/s;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/umeng/message/common/inter/IUTrack;->trackAppLaunch(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 354
    sput-boolean v0, Lcom/umeng/message/proguard/s;->a:Z

    :goto_0
    return-void
.end method
