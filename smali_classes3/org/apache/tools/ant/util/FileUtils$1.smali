.class Lorg/apache/tools/ant/util/FileUtils$1;
.super Ljava/lang/Object;
.source "FileUtils.java"

# interfaces
.implements Ljava/io/FilenameFilter;


# instance fields
.field private final synthetic this$0:Lorg/apache/tools/ant/util/FileUtils;

.field private final synthetic val$localFileName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/util/FileUtils;Ljava/lang/String;)V
    .locals 0

    .line 1287
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/util/FileUtils$1;->this$0:Lorg/apache/tools/ant/util/FileUtils;

    iput-object p2, p0, Lorg/apache/tools/ant/util/FileUtils$1;->val$localFileName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 1289
    iget-object p1, p0, Lorg/apache/tools/ant/util/FileUtils$1;->val$localFileName:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lorg/apache/tools/ant/util/FileUtils$1;->val$localFileName:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
