.class public Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Rsp;
.super Ljava/lang/Object;
.source "BeanPluginMd5.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Rsp"
.end annotation


# instance fields
.field public md5s:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Md5Info;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Rsp;->md5s:Ljava/util/ArrayList;

    return-void
.end method
