.class public Lorg/apache/tools/ant/taskdefs/Javadoc$GroupArgument;
.super Ljava/lang/Object;
.source "Javadoc.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Javadoc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "GroupArgument"
.end annotation


# instance fields
.field private packages:Ljava/util/Vector;

.field private final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Javadoc;

.field private title:Lorg/apache/tools/ant/taskdefs/Javadoc$Html;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/Javadoc;)V
    .locals 0

    .line 1439
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Javadoc$GroupArgument;->this$0:Lorg/apache/tools/ant/taskdefs/Javadoc;

    .line 1436
    new-instance p1, Ljava/util/Vector;

    invoke-direct {p1}, Ljava/util/Vector;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Javadoc$GroupArgument;->packages:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public addPackage(Lorg/apache/tools/ant/taskdefs/Javadoc$PackageName;)V
    .locals 1

    .line 1486
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Javadoc$GroupArgument;->packages:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addTitle(Lorg/apache/tools/ant/taskdefs/Javadoc$Html;)V
    .locals 0

    .line 1457
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Javadoc$GroupArgument;->title:Lorg/apache/tools/ant/taskdefs/Javadoc$Html;

    return-void
.end method

.method public getPackages()Ljava/lang/String;
    .locals 3

    .line 1494
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x0

    .line 1495
    :goto_0
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Javadoc$GroupArgument;->packages:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    const-string v2, ":"

    .line 1497
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1499
    :cond_0
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Javadoc$GroupArgument;->packages:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1501
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 1465
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Javadoc$GroupArgument;->title:Lorg/apache/tools/ant/taskdefs/Javadoc$Html;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Javadoc$Html;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public setPackages(Ljava/lang/String;)V
    .locals 2

    .line 1473
    new-instance v0, Ljava/util/StringTokenizer;

    const-string v1, ","

    invoke-direct {v0, p1, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1474
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1475
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    .line 1476
    new-instance v1, Lorg/apache/tools/ant/taskdefs/Javadoc$PackageName;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/Javadoc$PackageName;-><init>()V

    .line 1477
    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/taskdefs/Javadoc$PackageName;->setName(Ljava/lang/String;)V

    .line 1478
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/taskdefs/Javadoc$GroupArgument;->addPackage(Lorg/apache/tools/ant/taskdefs/Javadoc$PackageName;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1

    .line 1448
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Javadoc$Html;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/Javadoc$Html;-><init>()V

    .line 1449
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Javadoc$Html;->addText(Ljava/lang/String;)V

    .line 1450
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Javadoc$GroupArgument;->addTitle(Lorg/apache/tools/ant/taskdefs/Javadoc$Html;)V

    return-void
.end method
