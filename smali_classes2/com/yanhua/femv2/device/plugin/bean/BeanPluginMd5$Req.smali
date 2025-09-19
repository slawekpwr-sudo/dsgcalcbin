.class public Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Req;
.super Ljava/lang/Object;
.source "BeanPluginMd5.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Req"
.end annotation


# instance fields
.field public Data:Ljava/lang/String;

.field public Type:Ljava/lang/String;

.field public arrays:Ljava/util/ArrayList;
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

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Req;->Data:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Req;->Type:Ljava/lang/String;

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Req;->arrays:Ljava/util/ArrayList;

    return-void
.end method
