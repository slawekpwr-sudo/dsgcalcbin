.class Lorg/apache/tools/ant/taskdefs/Javadoc$1;
.super Ljava/lang/Object;
.source "Javadoc.java"

# interfaces
.implements Ljava/io/FilenameFilter;


# instance fields
.field private final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Javadoc;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Javadoc;)V
    .locals 0

    .line 2346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Javadoc$1;->this$0:Lorg/apache/tools/ant/taskdefs/Javadoc;

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    const-string p1, ".java"

    .line 2348
    invoke-virtual {p2, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Javadoc$1;->this$0:Lorg/apache/tools/ant/taskdefs/Javadoc;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Javadoc;->access$100(Lorg/apache/tools/ant/taskdefs/Javadoc;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "package.html"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method
