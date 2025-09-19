.class Lcom/yanhua/femv2/support/Update$7;
.super Ljava/lang/Object;
.source "Update.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/Update;->updateRes2(Ljava/util/List;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 440
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;)I
    .locals 0

    .line 443
    iget-object p1, p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->path:Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/commons/io/FilenameUtils;->getBaseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p2, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->path:Ljava/lang/String;

    invoke-static {p2}, Lorg/apache/commons/io/FilenameUtils;->getBaseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/Util;->compareVersion(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 440
    check-cast p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;

    check-cast p2, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/support/Update$7;->compare(Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;)I

    move-result p1

    return p1
.end method
