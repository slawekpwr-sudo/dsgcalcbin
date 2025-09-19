.class Lcom/yanhua/femv2/activity/FileManagerActivity$5;
.super Ljava/lang/Object;
.source "FileManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FileManagerActivity;->reloadData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FileManagerActivity;)V
    .locals 0

    .line 344
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$5;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 347
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$5;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$200(Lcom/yanhua/femv2/activity/FileManagerActivity;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 348
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 350
    iget-object v2, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$5;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$1000(Lcom/yanhua/femv2/activity/FileManagerActivity;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 352
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 354
    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_4

    aget-object v5, v0, v4

    .line 355
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 356
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 359
    :cond_0
    iget-object v6, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$5;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {v6}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$1000(Lcom/yanhua/femv2/activity/FileManagerActivity;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 360
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    const/4 v6, 0x1

    goto :goto_1

    :cond_2
    const/4 v6, 0x0

    :goto_1
    if-eqz v6, :cond_3

    .line 366
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 372
    :cond_4
    new-instance v0, Lcom/yanhua/femv2/activity/FileManagerActivity$5$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/FileManagerActivity$5$1;-><init>(Lcom/yanhua/femv2/activity/FileManagerActivity$5;)V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 379
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/io/File;

    .line 380
    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 381
    iget-object v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$5;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$1300(Lcom/yanhua/femv2/activity/FileManagerActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/FileManagerActivity$5$2;

    invoke-direct {v2, p0, v0}, Lcom/yanhua/femv2/activity/FileManagerActivity$5$2;-><init>(Lcom/yanhua/femv2/activity/FileManagerActivity$5;[Ljava/io/File;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
