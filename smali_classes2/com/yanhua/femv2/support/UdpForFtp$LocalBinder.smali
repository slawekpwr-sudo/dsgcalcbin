.class public Lcom/yanhua/femv2/support/UdpForFtp$LocalBinder;
.super Landroid/os/Binder;
.source "UdpForFtp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/support/UdpForFtp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "LocalBinder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/support/UdpForFtp;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/support/UdpForFtp;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/yanhua/femv2/support/UdpForFtp$LocalBinder;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public getService()Lcom/yanhua/femv2/support/UdpForFtp;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/yanhua/femv2/support/UdpForFtp$LocalBinder;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    return-object v0
.end method
