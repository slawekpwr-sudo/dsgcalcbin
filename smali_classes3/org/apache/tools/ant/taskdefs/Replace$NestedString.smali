.class public Lorg/apache/tools/ant/taskdefs/Replace$NestedString;
.super Ljava/lang/Object;
.source "Replace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Replace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "NestedString"
.end annotation


# instance fields
.field private buf:Ljava/lang/StringBuffer;

.field private final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Replace;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/Replace;)V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    .line 81
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->buf:Ljava/lang/StringBuffer;

    return-void
.end method


# virtual methods
.method public addText(Ljava/lang/String;)V
    .locals 1

    .line 89
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->buf:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->buf:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
