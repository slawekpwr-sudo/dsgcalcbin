.class Lcom/umeng/message/proguard/s$2;
.super Ljava/lang/Object;
.source "UPushTrackImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/s;->e()V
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

    .line 269
    iput-object p1, p0, Lcom/umeng/message/proguard/s$2;->a:Lcom/umeng/message/proguard/s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    const/4 v0, 0x0

    .line 272
    invoke-static {v0}, Lcom/umeng/message/proguard/s;->a(Z)Z

    return-void
.end method
