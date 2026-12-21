import { useRef, useState } from 'react'
import { Upload } from 'lucide-react'
import { toast } from 'sonner'
import { uploadImage } from '@/api/admin'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'

interface ImageFieldProps {
  id: string
  label: string
  value: string
  onChange: (url: string) => void
  previewClassName?: string
}

/** An image URL box with an "Upload" button. Uploading fills in the URL automatically. */
export function ImageField({ id, label, value, onChange, previewClassName = 'h-24 w-16' }: ImageFieldProps) {
  const fileInput = useRef<HTMLInputElement>(null)
  const [uploading, setUploading] = useState(false)

  const onFile = async (file?: File) => {
    if (!file) return
    setUploading(true)
    try {
      onChange(await uploadImage(file))
      toast.success('Image uploaded')
    } catch (e) {
      toast.error((e as Error).message)
    } finally {
      setUploading(false)
      if (fileInput.current) fileInput.current.value = ''
    }
  }

  return (
    <div className="space-y-2">
      <Label htmlFor={id}>{label}</Label>
      <div className="flex items-start gap-3">
        {value ? (
          <img src={value} alt="" className={`${previewClassName} shrink-0 rounded-md border object-cover`} />
        ) : (
          <div className={`${previewClassName} shrink-0 rounded-md border bg-muted`} />
        )}
        <div className="flex-1 space-y-2">
          <Input id={id} value={value} placeholder="https://… or upload a file"
            onChange={(e) => onChange(e.target.value)} />
          <input ref={fileInput} type="file" accept="image/jpeg,image/png,image/webp,image/gif" hidden
            onChange={(e) => onFile(e.target.files?.[0])} />
          <Button type="button" size="sm" variant="outline" disabled={uploading}
            onClick={() => fileInput.current?.click()}>
            <Upload /> {uploading ? 'Uploading…' : 'Upload image'}
          </Button>
        </div>
      </div>
    </div>
  )
}
