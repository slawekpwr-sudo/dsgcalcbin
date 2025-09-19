.class Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles$1;
.super Ljava/lang/Object;
.source "PluginListFiles.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;->init(Ljava/io/File;)Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles$1;->this$0:Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;)I
    .locals 5

    .line 106
    iget-wide v0, p2, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;->lastModified:J

    iget-wide v2, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;->lastModified:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 108
    iget-object p2, p2, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;->file:Ljava/lang/String;

    iget-object p1, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;->file:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    int-to-long v0, p1

    :cond_0
    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 103
    check-cast p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;

    check-cast p2, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles$1;->compare(Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;)I

    move-result p1

    return p1
.end method
