.class Lcom/umeng/message/proguard/s$1;
.super Ljava/lang/Object;
.source "UPushTrackImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/s;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/umeng/message/proguard/s;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/s;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/umeng/message/proguard/s$1;->d:Lcom/umeng/message/proguard/s;

    iput-object p2, p0, Lcom/umeng/message/proguard/s$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/proguard/s$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/umeng/message/proguard/s$1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 159
    :try_start_0
    iget-object v0, p0, Lcom/umeng/message/proguard/s$1;->d:Lcom/umeng/message/proguard/s;

    iget-object v1, p0, Lcom/umeng/message/proguard/s$1;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/umeng/message/proguard/s$1;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/umeng/message/proguard/s$1;->c:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/umeng/message/proguard/s;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 161
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method
