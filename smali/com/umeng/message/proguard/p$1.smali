.class Lcom/umeng/message/proguard/p$1;
.super Ljava/lang/Object;
.source "UPushImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/p;->onAppStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/message/proguard/p;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/p;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/umeng/message/proguard/p$1;->a:Lcom/umeng/message/proguard/p;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 118
    invoke-static {}, Lcom/umeng/message/proguard/s;->a()Lcom/umeng/message/proguard/s;

    move-result-object v0

    const-wide/16 v1, 0x2710

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/s;->a(J)V

    .line 119
    invoke-static {}, Lcom/umeng/message/proguard/s;->a()Lcom/umeng/message/proguard/s;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/proguard/s;->b()V

    return-void
.end method
