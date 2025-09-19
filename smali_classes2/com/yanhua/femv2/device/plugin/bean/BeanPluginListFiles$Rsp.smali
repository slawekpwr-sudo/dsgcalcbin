.class public Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;
.super Ljava/lang/Object;
.source "BeanPluginListFiles.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Rsp"
.end annotation


# instance fields
.field public curdir:Ljava/lang/String;

.field public files:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;",
            ">;"
        }
    .end annotation
.end field

.field public hasparent:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;->curdir:Ljava/lang/String;

    const/4 v0, 0x0

    .line 16
    iput v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;->hasparent:I

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;->files:Ljava/util/ArrayList;

    return-void
.end method
