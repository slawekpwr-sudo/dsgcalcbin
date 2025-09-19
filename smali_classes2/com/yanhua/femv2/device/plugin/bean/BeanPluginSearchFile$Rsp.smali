.class public Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Rsp;
.super Ljava/lang/Object;
.source "BeanPluginSearchFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Rsp"
.end annotation


# instance fields
.field public files:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$FileInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Rsp;->files:Ljava/util/ArrayList;

    return-void
.end method
